.. _mode-1:

#######
Mode 1 
#######

.. image:: Images/gui_mode_1.png

Mode 1 GUI consist of a left area where all needed informations regarding the robot and its state are and on the right, a camera video stream showing what's the robot see currently.

==============
State diagram
==============


.. image:: Images/IFU_mode_1.png

| When the robot starts in Mode 1, it is in the **Retracted** state (Yellow LEDs and red indicator on GUI) and in mode B1 by default.
| To move the robot, you must first deploy it by switching to ``DEPLOY`` mode and pushing the joystick up; once your enter ``DEPLOY`` mode, Yellow LEDs will starts to blink.
| Once the robot is fully deployed, it switches to the **Ready** state (Blue LEDs [B4] and green indicator on GUI) and movements in the other modes are enabled.

================
Mode description
================


* B1 :
    * **Left/Right** : Move the robot left or right in the world frame
    * **Up/Down** : Move the robot forward or backward in the world frame

* B1_BIS : 
    * **Left/Right** : Rotate the robot around the yaw axis in the world frame (make the gripper rotate horizontally to left or right while looking on same direction)
    * **Up/Down** : Move the robot to up or bottom in the world frame

* B1_TER : 
    * **Left/Right** : Move the robot left or right in the gripper frame
    * **Up/Down** : Move the robot forward or backward in the gripper frame
    **Note:** same axis as B1 but with the gripper frame. When the gripper is rotated, move will keep gripper direction

* B2 :
    * **Left/Right** : Move the robot left or right in the gripper frame
    * **Up/Down** : Move the robot up or down in the gripper frame

* DRINK : 
    * **Left/Right** : Rotate the robot around the roll axis and move the robot up and down to help with drinking motion
    * **Up/Down** : Move the robot up and down in the world frame

* B3 : 
    * **Left/Right** : Rotate the robot around the roll axis in the gripper frame (make the gripper rolls to the side)
    * **Up/Down** : Rotate the robot around the pitch axis in the gripper frame (make the gripper "looks" up or bottom)

* SPEED : 
    * **Up/Down** : Increase/Decrease the speed of the robot (1-8)

* B4 : 
    * **Up/Down** : Open/Close the gripper

* DEPLOY :
    * **Up/Down** : Deploy/Retract the robot arm

==================
Features
==================


Status description
------------------

.. |ico1| image:: Images/red_indicator.png
   :width: 20px

.. |ico2| image:: Images/orange_indicator.png
   :width: 20px

.. |ico3| image:: Images/green_indicator.png
   :width: 20px

.. |ico4| image:: Images/blue_indicator.png
   :width: 20px

.. |ico5| image:: Images/speed_level.png
   :width: 20px

From top to bottom the LED indicators on GUI are:

* Status :
    * |ico1| Red : Robot is consider retracted; movements in other modes are locked
    * |ico2| Orange : Deployement or retraction in progress
    * |ico3| Green : Robot is ready; movements are allowed

* Drink mode
    * |ico4| Blue : Robot is in drink mode

* Gripper lock
    * |ico2| Orange : Gripper is locked and cannot be opened/closed until unlocked by user

* Speed level
    * |ico5| : Current speed level of the robot (1 to 8)

* Joint [1-6] status
    * |ico1| Red : Actuator X has reached its limits or encountered an error (may needs to reboot the robot) => movements will be altered
    * |ico3| Green : Actuators are ready and operates without any troubles

Gripper closure direction
-------------------------

Below the main left area, you can customize on which direction you want to push the joystick to close the gripper according to your logic. (push / up by default) 
