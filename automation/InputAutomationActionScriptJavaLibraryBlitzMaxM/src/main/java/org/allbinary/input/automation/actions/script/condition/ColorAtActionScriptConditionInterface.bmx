' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses Point ColorRangeInterface

Interface ColorAtActionScriptConditionInterface
    Method getPoint:Point()
    Method setPoint(point_l:Point)
    Method getColorRangeInterface:ColorRangeInterface()
    Method setColorRangeInterface(colorRangeInterface_l:ColorRangeInterface)
    Method log()
End Interface

Type ColorAtActionScriptConditionInterface_S
    Global jinst:ColorAtActionScriptConditionInterface_S

    Function jc:ColorAtActionScriptConditionInterface_S()
        If jinst = Null Then
            jinst = New ColorAtActionScriptConditionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

