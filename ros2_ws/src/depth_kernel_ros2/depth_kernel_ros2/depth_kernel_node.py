import numpy as np
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import Image
from cv_bridge import CvBridge
from pynq import Overlay, allocate


class DepthKernelNode(Node):
    """Runs each incoming mono8 frame through the FPGA `depth_kernel` IP."""

    def __init__(self):
        super().__init__("depth_kernel_node")

        self.declare_parameter("xclbin_path", "/opt/xilinx/overlays/vadd/vadd.xclbin")
        self.declare_parameter("input_topic", "image_raw")
        self.declare_parameter("output_topic", "image_processed")

        xclbin_path = self.get_parameter("xclbin_path").value
        input_topic = self.get_parameter("input_topic").value
        output_topic = self.get_parameter("output_topic").value

        self.get_logger().info(f"Loading overlay: {xclbin_path}")
        self.overlay = Overlay(xclbin_path)
        self.kernel = self.overlay.depth_kernel_1

        self.bridge = CvBridge()
        self.in_buf = None
        self.out_buf = None
        self.buf_shape = None  # (height, width)

        self.sub = self.create_subscription(Image, input_topic, self.on_image, 10)
        self.pub = self.create_publisher(Image, output_topic, 10)

        self.get_logger().info(
            f"Subscribed to '{input_topic}', publishing to '{output_topic}'"
        )

    def ensure_buffers(self, height, width):
        if self.buf_shape == (height, width):
            return
        if self.in_buf is not None:
            self.in_buf.close()
            self.out_buf.close()
        self.in_buf = allocate(shape=(height, width), dtype=np.uint8)
        self.out_buf = allocate(shape=(height, width), dtype=np.uint8)
        self.buf_shape = (height, width)
        self.get_logger().info(f"(Re)allocated buffers for {width}x{height}")

    def on_image(self, msg: Image):
        # convert to a single-channel 8-bit frame, matching the kernel's in_img port
        frame = self.bridge.imgmsg_to_cv2(msg, desired_encoding="mono8")
        height, width = frame.shape

        self.ensure_buffers(height, width)

        self.in_buf[:] = frame
        self.in_buf.sync_to_device()

        self.kernel.call(self.in_buf, self.out_buf, width, height)
        self.out_buf.sync_from_device()

        out_msg = self.bridge.cv2_to_imgmsg(np.asarray(self.out_buf), encoding="mono8")
        out_msg.header = msg.header
        self.pub.publish(out_msg)

    def destroy_node(self):
        if self.in_buf is not None:
            self.in_buf.close()
            self.out_buf.close()
        super().destroy_node()


def main(args=None):
    rclpy.init(args=args)
    node = DepthKernelNode()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
