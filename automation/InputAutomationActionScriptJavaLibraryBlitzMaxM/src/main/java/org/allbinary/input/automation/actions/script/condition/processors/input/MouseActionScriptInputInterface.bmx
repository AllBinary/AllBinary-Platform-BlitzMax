' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses ProfileActionScriptInputInterface Point

Interface MouseActionScriptInputInterface Extends ProfileActionScriptInputInterface
    Method setPoint(point_l:Point)
    Method getPoint:Point()
    Method getButtonClicks:Int()
    Method setButtonClicks(buttons:Int)
    Method log()
End Interface

Type MouseActionScriptInputInterface_S
    Global jinst:MouseActionScriptInputInterface_S

    Function jc:MouseActionScriptInputInterface_S()
        If jinst = Null Then
            jinst = New MouseActionScriptInputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

