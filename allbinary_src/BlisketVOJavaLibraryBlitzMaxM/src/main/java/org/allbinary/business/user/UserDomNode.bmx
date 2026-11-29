' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses DomNodeInterface TableMappingInterface StringUtil HashMap EntryData UserData ModDomHelper Node Document Exception

Type UserDomNode Extends JObject Implements DomNodeInterface
    Field dataMappingInterface_UserDomNode:TableMappingInterface
    

    Method jinit_UserDomNode:UserDomNode(dataMappingInterface:TableMappingInterface)
        Self.dataMappingInterface_UserDomNode = dataMappingInterface
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        Local hashMap_l:HashMap = Self.dataMappingInterface_UserDomNode.toHashMap()
        hashMap_l.put(EntryData_S.getInstance().LASTMODIFIED, EMPTY_STRING)
        hashMap_l.put(EntryData_S.getInstance().ENCRYPTION, EMPTY_STRING)
        hashMap_l.put(UserData_S.jc().PASSWORD, EMPTY_STRING)
        Return ModDomHelper_S.createNameValueNodes(document_l, UserData_S.jc().NAME, hashMap_l)
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method view:String()
        Return ""
    End Method
End Type

Type UserDomNode_S
    Global jinst:UserDomNode_S

    Function jc:UserDomNode_S()
        If jinst = Null Then
            jinst = New UserDomNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

