Hextor cannot be compiled as native Linux executable because it uses VCL control library. But it can be run under Wine.
Most features work under Wine, although it may not be very stable. 

Known issues:

* If fonts in the editor look strange, you have to manually copy "Consolas" and "Courier new" ttf fonts from Windows machine to ~/.fonts
* Closing individual editor tabs does not work properly
* Random errors like "Could not register tab", especially when using features related to scripts. Seems to depend on which control is focused when issuing commands.

If you're interested in using Hextor in Wine, but run into some critical bug, please email me or post an issue on github. 
