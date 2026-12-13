# Mouse-Controller
A barebones application to remap buttons of a mouse to different keys on the keyboard. It also allows for the sensitivity of the mouse to be adjusted based on a slider multiplier. It was made using evdev and gtk for the ui. There are known limitations listed at the bottom.
 
**Note:** This was made as a final project for a sophomore level class and is not being maintained.

<img width="682" height="548" alt="Mouse Controller device select" src="https://github.com/Mc-Breezy/Mouse-Controller/blob/main/imgs/Screenshot%20from%202026-06-09%2012-05-58.png" />
<img width="568" height="662" alt="Mouse Controller editor page" src="https://github.com/Mc-Breezy/Mouse-Controller/blob/main/imgs/Screenshot%20from%202026-06-09%2012-19-07.png" />

# Installation
The program relies on several dependencies.

The dependencies are `gcc, gtk4, libevdev, and make.`

To install **`gcc`** on **`Ubuntu/Debian`**, use the following command:
```bash
sudo apt install gcc
```
To install **`make`** on **`Ubuntu/Debian`**, use the following command:
```bash
sudo apt install make
```

To install **`gtk4`** on **`Ubuntu/Debian`**, use the following command:
```bash
sudo apt install libgtk-4-dev
```

To install **`libevdev`** on **`Ubuntu/Debian`**, use the following command:
```bash
sudo apt install libevdev-dev
```

After the dependencies have been installed, in the root directory of the project use the command:
```bash
make
``` 
Then run the program with root via 
```bash
sudo ./build/mousecontroller
``` 

# Known Limitations/Bugs
- Can only grab one device at a time, meaning only one device can be remapped at a time.
- Sometimes includes keyboards as a type of mouse.
- Cannot adjust sensitivity live, device must be ungrabbed then regrabbed.
- Sensitivity is adjusted by a slider with no value given or ability to type out the sensitivity. 