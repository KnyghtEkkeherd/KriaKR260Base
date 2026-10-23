from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    xclbin_path_arg = DeclareLaunchArgument(
        "xclbin_path", default_value="/opt/xilinx/overlays/vadd/vadd.xclbin"
    )
    input_topic_arg = DeclareLaunchArgument("input_topic", default_value="image_raw")
    output_topic_arg = DeclareLaunchArgument(
        "output_topic", default_value="image_processed"
    )

    node = Node(
        package="depth_kernel_ros2",
        executable="depth_kernel_node",
        name="depth_kernel_node",
        output="screen",
        parameters=[
            {
                "xclbin_path": LaunchConfiguration("xclbin_path"),
                "input_topic": LaunchConfiguration("input_topic"),
                "output_topic": LaunchConfiguration("output_topic"),
            }
        ],
    )

    return LaunchDescription(
        [xclbin_path_arg, input_topic_arg, output_topic_arg, node]
    )
