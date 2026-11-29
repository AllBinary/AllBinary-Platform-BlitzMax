' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses DomNodeInterface TransformInfoInterface Exception ModDomHelper TransformInfoData Node Document

Type TransformInfoInterfaceView Extends JObject Implements DomNodeInterface
    Field transformInfoInterface_TransformInfoInterfaceView_t:TransformInfoInterface
    

    Method jinit_TransformInfoInterfaceView:TransformInfoInterfaceView(transformInfoInterface_l:TransformInfoInterface)
        Self.transformInfoInterface_TransformInfoInterfaceView_t = transformInfoInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return ModDomHelper_S.createNameValueNodes(document_l, TransformInfoData_S.getInstance().NAME, Self.transformInfoInterface_TransformInfoInterfaceView_t.toHashMap())
    End Method
End Type

Type TransformInfoInterfaceView_S
    Global jinst:TransformInfoInterfaceView_S

    Function jc:TransformInfoInterfaceView_S()
        If jinst = Null Then
            jinst = New TransformInfoInterfaceView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

