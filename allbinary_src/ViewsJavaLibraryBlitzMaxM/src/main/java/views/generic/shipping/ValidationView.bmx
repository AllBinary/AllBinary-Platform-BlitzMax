' Generated Code Do Not Modify
' package views.generic.shipping
' juses ShippingMethodsView ValidationComponentInterface TransformInfoInterface Exception JBoolean Document Node MESSAGES

Type ValidationView Extends ShippingMethodsView Implements ValidationComponentInterface
    

    Method jinit_ValidationView:ValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_ShippingMethodsView(transformInfoInterface_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        Return MESSAGES_S.jc().CONTACTADMIN
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type ValidationView_S
    Global jinst:ValidationView_S

    Function jc:ValidationView_S()
        If jinst = Null Then
            jinst = New ValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

