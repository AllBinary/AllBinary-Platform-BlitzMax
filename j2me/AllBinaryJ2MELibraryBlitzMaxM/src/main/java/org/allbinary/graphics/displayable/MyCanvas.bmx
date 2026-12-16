' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses Canvas DisplayableInterface MyCommandInterface LogUtil CommonStrings CanvasStrings StringUtil DisplayInfoSingleton BasicArrayList ABStack NullCommandListener CommandListener StdUtil Command MyCommandsFactory Exception Graphics TouchJ2ME Sound

Type MyCanvas Extends Canvas Implements DisplayableInterface, MyCommandInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field canvasStrings_t:CanvasStrings
    Field stringUtil_t:StringUtil
    Field displayInfo:DisplayInfoSingleton
    Field name_MyCanvas:String
    Field childNameList_MyCanvas:BasicArrayList
    Field commandStack_MyCanvas:ABStack
    Field commandListener_MyCanvas_t:CommandListener
    Field paused_MyCanvas:Int
    Field touchME_MyCanvas:TouchJ2ME

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyCanvas()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.canvasStrings_t = CanvasStrings_S.getInstance()
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.displayInfo = DisplayInfoSingleton_S.getInstance()
        Self.commandListener_MyCanvas_t = NullCommandListener_S.jc().NULL_COMMAND_LISTENER
        Self.touchME_MyCanvas = New TouchJ2ME.jinit_TouchJ2ME()
    End Method
    

    Method jinit_MyCanvas:MyCanvas(name:String, childNameList:BasicArrayList)
        Self.jinit_Canvas()
        Self.jfields_MyCanvas()
        Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR_t, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.displayInfo.update(Self, Self.canvasStrings_t.CONSTRUCTOR_t)
        Self.name_MyCanvas = name
        Self.childNameList_MyCanvas = childNameList
        Self.commandStack_MyCanvas = StdUtil_S.getInstance().createStack()
        Return Self
    End Method
    

    Method getWidth:Int()
        Return Super.getWidth()
    End Method
    

    Method getHeight:Int()
        Return Super.getHeight()
    End Method
    

    Method setFullScreenMode(mode:Int)
        Super.setFullScreenMode(mode)
        Self.displayInfo.update(Self, Self.canvasStrings_t.SET_FULL_SCREEN_MODE)
    End Method
    

    Method sizeChanged(w:Int, h:Int)
        Self.displayInfo.update(Self, Self.canvasStrings_t.SIZE_CHANGED)
    End Method
    

    Method getCommandStack:ABStack()
        Return Self.commandStack_MyCanvas
    End Method
    

    Method isCommand:Int(command_l:Command)
        Return Self.commandStack_MyCanvas.contains(command_l)
    End Method
    

    Method addCommand(command_l:Command)
        If (Not Self.commandStack_MyCanvas.contains(command_l)) Then
            Self.commandStack_MyCanvas.push(command_l)
            Super.addCommand(command_l)
        End If
    End Method
    

    Method removeCommand(command_l:Command)
        Self.commandStack_MyCanvas.removeElement(command_l)
        Super.removeCommand(command_l)
    End Method
    

    Method removeAllCommands()
        Local size:Int = Self.commandStack_MyCanvas.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Super.removeCommand(Command(Self.commandStack_MyCanvas.pop()))
                index :+ 1
            Wend
        End If
    End Method
    

    Method setCommandListener(l:CommandListener)
        Super.setCommandListener(l)
        Self.commandListener_MyCanvas_t = l
    End Method
    

    Method getCustomCommandListener:CommandListener()
        Return Self.commandListener_MyCanvas_t
    End Method
    

    Method isPaused:Int()
        Return Self.paused_MyCanvas
    End Method
    

    Method removePauseCommand()
        Self.removeCommand(MyCommandsFactory_S.getInstance().PAUSE_COMMAND)
    End Method
    

    Method pause()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.canvasStrings_t.PAUSE)
        Self.removePauseCommand()
        Self.addCommand(MyCommandsFactory_S.getInstance().RESUME_COMMAND)
        Self.setPaused(True)
    End Method
    

    Method unPause()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.canvasStrings_t.UN_PAUSE)
        Self.removeCommand(MyCommandsFactory_S.getInstance().RESUME_COMMAND)
        Self.addCommand(MyCommandsFactory_S.getInstance().PAUSE_COMMAND)
        Self.setPaused(False)
    End Method
    

    Method process()
        Self.displayInfo.process()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method draw(graphics_l:Graphics)
    End Method
    

    Method hasChild:Int(displayable:MyCanvas)
        Return Self.childNameList_MyCanvas.contains(displayable.name_MyCanvas)
    End Method
    

    Method destroy()
        Self.logUtil_t.putF("Destroyed MyCanvas", Self, "destroy")
    End Method
    

    Method setPaused(isPaused:Int)
        Self.paused_MyCanvas = isPaused
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
    End Method
    

    Method keyRepeatedByDevice(keyCode:Int, deviceId:Int)
    End Method
    

    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
    End Method
    

    Method pointerDragged(x:Int, y:Int)
        Self.touchME_MyCanvas.pointerDragged(x, y)
    End Method
    

    Method pointerPressed(x:Int, y:Int)
        Self.touchME_MyCanvas.pointerPressed(x, y)
    End Method
    

    Method pointerReleased(x:Int, y:Int)
        Self.touchME_MyCanvas.pointerReleased(x, y)
    End Method
    

    Method nextSong(nextSongSound:Sound, leftVolume:Int, rightVolume:Int)
    End Method
End Type

Type MyCanvas_S
    Global jinst:MyCanvas_S

    Function jc:MyCanvas_S()
        If jinst = Null Then
            jinst = New MyCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

