' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses Visitor DisplayInfoSingleton ScreenInfo Command BooleanFactory GameCommandsFactory

Type LimitCommandsVisitor Extends Visitor
    Field isNotSmallDisplay_LimitCommandsVisitor:Int
    

    Method jinit_LimitCommandsVisitor:LimitCommandsVisitor()
        Self.jinit_Visitor()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Self.isNotSmallDisplay_LimitCommandsVisitor = (displayInfo.isPortrait() And (displayInfo.getLastHeight() > ScreenInfo_S.getInstance().SMALL_WIDTH)) Or ((Not displayInfo.isPortrait()) And (displayInfo.getLastHeight() > ScreenInfo_S.getInstance().SMALL_HEIGHT))
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Local command_l:Command = Command(anyType)
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        If ((Self.isNotSmallDisplay_LimitCommandsVisitor Or (command_l.getPriority() = 1)) Or (command_l = GameCommandsFactory_S.getInstance().EXIT_COMMAND)) Or (command_l = GameCommandsFactory_S.getInstance().EXIT_WITHOUT_PROGRESS_COMMAND) Then
            Return booleanFactory_l.TRUE_
        Else
            Return booleanFactory_l.FALSE_
        End If
        Return Null
    End Method
End Type

Type LimitCommandsVisitor_S
    Global jinst:LimitCommandsVisitor_S

    Function jc:LimitCommandsVisitor_S()
        If jinst = Null Then
            jinst = New LimitCommandsVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

