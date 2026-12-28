###############
Getting Started
###############

.. toctree::
   :titlesonly:
   :hidden:

.. contents:: Contents
   :depth: 2
   :local:

============
Requirements
============

Common for all methods
----------------------

[preferred] Using Docker
-------------

Docker images are already availables, ready to uses for easy access / more friction-less developer experience.

For more information and installation instructions for Docker, visit this link: `Docker install Documentation`_ (Windows: `Docker Windows install Documentation`_).

.. _Docker install Documentation: https://docs.docker.com/engine/install/
.. _Docker Windows install Documentation: https://docs.docker.com/desktop/setup/install/windows-install/

Local
------

If you want to rather uses local install, you needs to install first the corresponding ros2 distribution on your computer.

You can find more information about the ROS 2 distribution and installation instructions at the following link: `ROS 2 Jazzy Documentation`_.

.. _ROS 2 Jazzy Documentation: https://docs.ros.org/en/jazzy/index.html

============
Install
============

ROS Explorer project
--------------------

[common] First you have to clone Explorer project main repository.

.. code-block:: console

    git clone git@github.com:ORTHOPUS-EXPLORER/explorer_ws.git

Then you either use devcontainer, Docker or local ROS install method.

Using Docker with devcontainer
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Open previously cloned Explorer workspace project in VS Code (or any `Dev Containers`_-compatible editor, but the steps described here are for VS Code)

1. Install the `Dev Containers extension`_.
2. Open the workspace folder in VS Code and select **Reopen in Container**.
3. The container builds the workspace automatically on creation (``.devcontainer/build.sh``).
4. You're ready to launch any ROS-related commands in your VS Code terminal

.. _Dev Containers: https://containers.dev/
.. _Dev Containers extension: https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers

Using Docker (standalone)
^^^^^^^^^^^^^^^^^^^^^^^^^

Prebuilt images are hosted on `our Github Registry`_ and available publicly; a development image exist and includes development packages (build tools, debugging) and ros2 dependencies needed by this project.

Pull & run:

.. code-block:: console
    
    docker pull ghcr.io/orthopus-explorer/explorer_stack/dev:jazzy-latest
    // Do not forget to replace $YOUR_PATH_TO_EXPLORER_WS_DIRECTORY
    docker run -it --network=host --privileged --ipc=host --ulimit rtprio=99 --ulimit memlock=-1  --device /dev/dri:/dev/dri  --device /dev/input:/dev/input -e DISPLAY="$DISPLAY" --volume=/tmp/.X11-unix:/tmp/.X11-unix --volume=/$YOUR_PATH_TO_EXPLORER_WS_DIRECTORY/explorer_ws:/root/explorer_ws/ ghcr.io/orthopus-explorer/explorer_stack/dev:jazzy-latest bash

Or build an image locally instead of pulling:

.. code-block:: console
    
    docker build --target explorer_dev -t explorer_stack:dev .

You can now execute any commands inside your docker container and by providing a volume to explorer_ws directory, your build/install folders will be preserved between sessions.

.. _our Github Registry: https://github.com/orgs/ORTHOPUS-EXPLORER/packages

Local
^^^^^

To install all the libraries required to run the project, execute the following commands inside the cloned Git repository:

.. code-block:: console
    
    rosdep install -i -y --ignore-src --from-paths .

Then, build and source the project with these commands:

.. code-block:: console

    colcon build --symlink-install
    source install/setup.bash

You can now go to the :ref:`software` chapter and try running the different commands from :ref:`actuator`, :ref:`explorer` or :ref:`explorer-on-wheelchair` .


VESC tool (VESC firmware + VESC config GUI)
----------------------------------------------------

First you have to clone our developer environment `repository for VESC`_.

.. code-block:: console

    git clone git@github.com:ORTHOPUS-EXPLORER/vesc_devenv.git

Then you either use Docker or you install locally dependencies.

.. _repository for VESC: https://github.com/ORTHOPUS-EXPLORER/vesc_devenv

Using Docker with devcontainer
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Open previously cloned ``VESC devenv`` project in VS Code (or any `Dev Containers`_-compatible editor, but the steps described here are for VS Code)

1. Install the `Dev Containers extension`_.
2. Open the workspace folder in VS Code and select **Reopen in Container**.
3. You're ready to launch any VESC devenv related commands in your VS Code terminal

.. _Dev Containers: https://containers.dev/
.. _Dev Containers extension: https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers


Using Docker (standalone)
^^^^^^^^^^^^^^^^^^^^^^^^^

A prebuilt image is hosted on `our Github Registry`_ and available publicly.

Pull & run:

.. code-block:: console
    
    docker pull ghcr.io/orthopus-explorer/vesc_devenv:latest
    // Do not forget to replace $YOUR_PATH_TO_VESC_DEVENV_REPOSITORY
    docker run -it --privileged --network host -e DISPLAY="$DISPLAY" --volume=/tmp/.X11-unix:/tmp/.X11-unix --volume=/$YOUR_PATH_TO_VESC_DEVENV_REPOSITORY/explorer_ws:/src ghcr.io/orthopus-explorer/vesc_devenv:latest bash

Or build an image locally instead of pulling:

.. code-block:: console
    
    docker build -t vesc_devenv:dev .

You can now execute any ``vesc_devenv`` scripts inside your docker container.

.. _our Github Registry: https://github.com/orgs/ORTHOPUS-EXPLORER/packages


Local
^^^^^

You have to install all needed apt packages dependencies to be able to build the firmware and run VESC tool (GUI):

.. code-block:: console

        apt-get update && apt-get install -y --no-install-recommends \
        # --- vesc_firmware build ---
        build-essential \
        git \
        openssh-client \
        ca-certificates \
        wget \
        bzip2 \
        # --- vesc_tool build: Qt5 modules from vesc_tool.pro ---
        qtbase5-dev \
        qtbase5-private-dev \
        qttools5-dev-tools \
        qtquickcontrols2-5-dev \
        libqt5svg5-dev \
        libqt5serialport5-dev \
        libqt5serialbus5-dev \
        qtconnectivity5-dev \
        qtpositioning5-dev \
        libqt5gamepad5-dev \
        # --- vesc_tool runtime: QML modules imported by the .qml files ---
        qml-module-qtqml-models2 \
        qml-module-qtquick2 \
        qml-module-qtquick-window2 \
        qml-module-qtquick-layouts \
        qml-module-qtquick-controls \
        qml-module-qtquick-controls2 \
        qml-module-qtquick-templates2 \
        qml-module-qtquick-dialogs \
        qml-module-qtquick-extras \
        qml-module-qtgraphicaleffects \
        qml-module-qt-labs-folderlistmodel \
        qml-module-qt-labs-platform \
        qml-module-qt-labs-settings

[only the first time] Inside the clone Git repository, executes the script ``setup_devenv.sh`` that will clone `ORTHOPUS VESC firmware repository`_ and `ORTHOPUS VESC tooling repository`_:

.. code-block:: console

    ./setup_devenv.sh

.. _ORTHOPUS VESC firmware repository: https://github.com/ORTHOPUS-EXPLORER/vesc_firmware
.. _ORTHOPUS VESC tooling repository: https://github.com/ORTHOPUS-EXPLORER/vesc_tool

VESC Firmware
"""""""""""""

In order to build the VESC firmware, execute the ``make_fw_a50s_v23c_8s.sh`` script:

.. code-block:: console

    ./make_fw_a50s_v23c_8s.sh

VESC tool (GUI)
"""""""""""""""

You have to build the VESC tool GUI by executing script ``build_vesc_tool.sh``:

.. code-block:: console

    ./build_vesc_tool.sh