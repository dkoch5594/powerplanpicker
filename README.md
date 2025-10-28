# PowerPlanPicker
[Rainmeter](https://www.rainmeter.net/) skin that shows you what Windows power plan you're using and allows you to easily change it.
<p align="center">
    <img alt="powerplanpicker skin" src="powerplanpicker.gif">
</p>

## But... Why?
My daily driver is a laptop, so battery management is impotant. Typically I'll use the *Balanced* plan when I'm charging, and the *Power Saver*[^1] plan when I'm on battery. However, sometimes I need to do something hefty, like run some VMs when my battery is full. I don't want to over charge the battery just to get some juice, so I made a desktop widget that will allow me to change the plan easily.

## Installing
*Prerequisite* - Install [Rainmeter](https://www.rainmeter.net/)

### Option 1 - .rmskin package
Rainmeter recommends installing new skins via .rmskin packages
1. Download the latest [release](https://github.com/dkoch5594/powerplanpicker/releases)
2. Follow the [official instructions](https://docs.rainmeter.net/manual/installing-skins/#InstallAutomatically) for installing

### Option 2 - use git
Use git to clone this repository into the Rainmeter Skins hierarchy
1. Run this command to clone the repository:  
`git clone https://github.com/dkoch5594/powerplanpicker.git %USERPROFILE\Documents\Rainmeter\Skins\dkoch5594\powerplanpicker.git`
2. Open the RainMeter Manager and activate the skin

### Option 3 - manually
Download this repository as an archive (.zip, .7z, etc.) and install it manually
1. Download the repository in your preferred format
2. Extract the contents to %USERPROFILE%\Documents\Rainmeter\Skins\dkoch5594\powerplanpicker
3. Open the RainMeter Manager and activate the skin

## Features
- [x] Shows which of the default plans is active
- [x] Allows you to switch plans by clicking UI elements
- [ ] Supports custom power plans
- [ ] Indicates when Energy Saver[^1] is on

[^1]: Note that *Power Saver* is a low performance power plan and *Energy Saver* is the Windows emergency low battery mode.