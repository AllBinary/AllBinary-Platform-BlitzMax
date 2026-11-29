' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses ProfileActionScriptOutputInterface ImageTypes

Interface ImageActionScriptOutputInterface Extends ProfileActionScriptOutputInterface
    Method getImageTypes:ImageTypes()
    Method setImageTypes(imageTypes_l:ImageTypes)
    Method isSaved:Int()
    Method setSaved(saved:Int)
    Method isDisplay:Int()
    Method setDisplay(display:Int)
    Method log()
End Interface

Type ImageActionScriptOutputInterface_S
    Global jinst:ImageActionScriptOutputInterface_S

    Function jc:ImageActionScriptOutputInterface_S()
        If jinst = Null Then
            jinst = New ImageActionScriptOutputInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

