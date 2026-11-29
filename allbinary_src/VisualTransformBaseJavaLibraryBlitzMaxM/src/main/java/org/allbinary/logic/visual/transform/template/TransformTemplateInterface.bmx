' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template
' juses Exception

Interface TransformTemplateInterface
    Method getName:String()
End Interface

Type TransformTemplateInterface_S
    Global jinst:TransformTemplateInterface_S

    Function jc:TransformTemplateInterface_S()
        If jinst = Null Then
            jinst = New TransformTemplateInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

