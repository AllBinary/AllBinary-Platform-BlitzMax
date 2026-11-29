' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoDomNode DomNodeInterface TransformInfoInterface Exception TransformInfoData Node Attr NamedNodeMap Document

Type TransformInfoDomNodeView Extends TransformInfoDomNode Implements DomNodeInterface
    

    Method jinit_TransformInfoDomNodeView:TransformInfoDomNodeView(transformInfoInterface_l:TransformInfoInterface, mapping:String)
        Self.jinit_TransformInfoDomNode(transformInfoInterface_l, mapping)
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNodeView:TransformInfoDomNodeView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoDomNode(transformInfoInterface_l)
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNodeView:TransformInfoDomNodeView(name:String, mappedName:String)
        Self.jinit_TransformInfoDomNode(name, mappedName)
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNodeView:TransformInfoDomNodeView(name:String)
        Self.jinit_TransformInfoDomNode(name, "")
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local subViewNode:Node = document_l.createElement(transformInfoData_l.NAME)
        Local viewNameAttr:Attr = document_l.createAttribute(transformInfoData_l.NAME)
        viewNameAttr.setValue(Self.getTransformInfoInterface().getName())
        Local componentNodeAttributes:NamedNodeMap = subViewNode.getAttributes()
        componentNodeAttributes.setNamedItem(viewNameAttr)
        If Self.getMappedName() <> Null Then
            Local mappedNameAttr:Attr = document_l.createAttribute(transformInfoData_l.MAPPED)
            mappedNameAttr.setValue(Self.getMappedName())
            componentNodeAttributes.setNamedItem(mappedNameAttr)
        End If
        Return subViewNode
    End Method
End Type

Type TransformInfoDomNodeView_S
    Global jinst:TransformInfoDomNodeView_S

    Function jc:TransformInfoDomNodeView_S()
        If jinst = Null Then
            jinst = New TransformInfoDomNodeView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

