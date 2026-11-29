' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses ProfileActionScriptInputInterface JInteger

Interface KeyboardActionScriptInputInterface Extends ProfileActionScriptInputInterface
    Method getDelayBetweenKeys:Int()
    Method getKeyArray:JInteger[]()
    Method isPress:Int()
    Method isRelease:Int()
    Method isNormal:Int()
    Method setPress(press:Int)
    Method setRelease(release_:Int)
    Method setNormal()
    Method getText:String()
    Method setText(text:String)
    Method log()
End Interface

Type KeyboardActionScriptInputInterface_S
    Global jinst:KeyboardActionScriptInputInterface_S

    Function jc:KeyboardActionScriptInputInterface_S()
        If jinst = Null Then
            jinst = New KeyboardActionScriptInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

