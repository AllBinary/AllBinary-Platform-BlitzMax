' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses CategoryView TransformInterface CategoryInterface TransformDocumentInterface TransformInfoInterface Exception DomDocumentHelper Document

Type CategoryComponent Extends CategoryView Implements TransformInterface
    Field NO_TYPE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryComponent()
        Self.NO_TYPE = 0
    End Method
    

    Method jinit_CategoryComponent:CategoryComponent(categoryInterface_l:CategoryInterface)
        Self.jinit_CategoryView(categoryInterface_l)
        Self.jfields_CategoryComponent()
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return Self.NO_TYPE
    End Method
    

    Method getTransformDocumentInterface:TransformDocumentInterface()
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Null
    End Method
    

    Method setTransformDocumentInterface(viewDocumentInterface:TransformDocumentInterface)
    End Method
    

    Method toXmlDoc:Document()
        Local document_l:Document = DomDocumentHelper_S.create()
        document_l.appendChild(New CategoryView.jinit_CategoryView(Self.getCategoryInterface()).toXmlNode(document_l))
        Return document_l
    End Method
    

    Method view:String()
        Return ""
    End Method
End Type

Type CategoryComponent_S
    Global jinst:CategoryComponent_S

    Function jc:CategoryComponent_S()
        If jinst = Null Then
            jinst = New CategoryComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

