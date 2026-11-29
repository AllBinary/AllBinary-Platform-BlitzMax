' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoInterface Exception

Interface CompositeTransformInfoInterface
    Method getTransformInfoInterface:TransformInfoInterface()
End Interface

Type CompositeTransformInfoInterface_S
    Global jinst:CompositeTransformInfoInterface_S

    Function jc:CompositeTransformInfoInterface_S()
        If jinst = Null Then
            jinst = New CompositeTransformInfoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

