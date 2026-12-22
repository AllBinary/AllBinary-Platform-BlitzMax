' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses Form MyCommandInterface MenuListener NullUtil NullCommandListener StringUtil BasicColorFactory LogUtil CommonStrings ScreenRepaintProcessorFactory Processor ABStack StdUtil Exception CommandListener BasicColor Command

Type CommandForm Extends Form Implements MyCommandInterface, MenuListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field repaintProcessor_CommandForm:Processor
    Field commandStack_CommandForm:ABStack

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandForm()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.repaintProcessor_CommandForm = ScreenRepaintProcessorFactory_S.getInstance().create(Self)
    End Method
    

    Method jinit_CommandForm:CommandForm(commandListener_l:CommandListener, formTitle:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_Form(formTitle)
        Self.jfields_CommandForm()
        Self.commandStack_CommandForm = StdUtil_S.getInstance().createStack()
        Try
            Self.repaintProcessor_CommandForm.process()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
    End Method
    

    Method open()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "open")
    End Method
    

    Method close()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CLOSE)
    End Method
    

    Method update()
        Self.repaintProcessor_CommandForm.process()
    End Method
    

    Method getSourceId:Int()
        Return 0
    End Method
    

    Method addCommand(command_l:Command)
        Self.commandStack_CommandForm.push(command_l)
        Super.addCommand(command_l)
    End Method
    

    Method removeAllCommands()
        Local size:Int = Self.commandStack_CommandForm.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Super.removeCommand(Command(Self.commandStack_CommandForm.pop()))
                index :+ 1
            Wend
        End If
    End Method
End Type

Type CommandForm_S
    Global jinst:CommandForm_S
    Field NULL_COMMAND_FORM:Object

    Function jc:CommandForm_S()
        If jinst = Null Then
            jinst = New CommandForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COMMAND_FORM = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullCommandForm:CommandForm()
        If CommandForm_S.jc().NULL_COMMAND_FORM = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN77512:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN77536:BasicColor = BasicColorFactory_S.getInstance().BLACK; CommandForm_S.jc().NULL_COMMAND_FORM = New CommandForm.jinit_CommandForm(NullCommandListener_S.jc().NULL_COMMAND_LISTENER, jhaN77512, jhaN77536, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return CommandForm(CommandForm_S.jc().NULL_COMMAND_FORM)
    End Function
End Type

