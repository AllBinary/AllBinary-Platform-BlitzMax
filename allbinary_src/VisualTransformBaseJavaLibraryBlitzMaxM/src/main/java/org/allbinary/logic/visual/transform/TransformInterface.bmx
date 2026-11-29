' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses DomDocumentMappingInterface CompositeTransformInfoInterface TransformDocumentInterface Exception

Interface TransformInterface Extends DomDocumentMappingInterface, CompositeTransformInfoInterface
    Method getTypeId:Int()
    Method setTransformDocumentInterface(viewDocumentInterface:TransformDocumentInterface)
    Method getTransformDocumentInterface:TransformDocumentInterface()
    Method view:String()
End Interface

Type TransformInterface_S
    Global jinst:TransformInterface_S

    Function jc:TransformInterface_S()
        If jinst = Null Then
            jinst = New TransformInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

