from setuptools import setup, find_packages

package_name = "depth_kernel_ros2"

setup(
    name=package_name,
    version="0.0.1",
    packages=find_packages(exclude=["test"]),
    data_files=[
        ("share/ament_index/resource_index/packages", ["resource/" + package_name]),
        ("share/" + package_name, ["package.xml"]),
        ("share/" + package_name + "/launch", ["launch/depth_kernel.launch.py"]),
    ],
    install_requires=["setuptools"],
    zip_safe=True,
    maintainer="Wiktor Kowalczyk",
    maintainer_email="hevyrex@gmail.com",
    description="ROS2 node that runs image frames through the KR260 depth_kernel FPGA IP via PYNQ",
    license="Apache-2.0",
    entry_points={
        "console_scripts": [
            "depth_kernel_node = depth_kernel_ros2.depth_kernel_node:main",
        ],
    },
)
