##################################
Flash SD card (gripper controller)
##################################

Gripper controller OS runs on an SD card (see :ref:`gripper_controller`) so you may needs to flash a new SD card to replace a faulty ones.

First, download the following .zip files containing the .img file to flash on the SD Card: `radxa-debian-11-orthopus.zip <https://drive.google.com/file/d/1kpprwuBdqX2TPtUFk-opVOGYor5Rb4nD/view?usp=sharing>`_

Now you have to extract it on your computer and plug the SD card to your computer (usually with a SD card to usb adapter).
Then you're ready to flash the SD card but the method is up to you depending of your OS but a simple, cross platform solution is to download: `Balena Etcher <https://etcher.io/>`_

Balena Etcher looks like this:

.. image:: Images/flash_sd_card_balena.png

You have to select the previously downloaded .img file (``Flash from file``), then select the SD card target (``Select target``) and click on ``Flash!`` and then Balena Etcher will do the rest.