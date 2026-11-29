' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses DomNodeInterface AbFile FileTableMapping TableMappingInterface HashMap ModDomHelper Node Document Exception

Type FileDomDataModel Extends JObject Implements DomNodeInterface
    Field file_FileDomDataModel:AbFile
    

    Method jinit_FileDomDataModel:FileDomDataModel(file:AbFile)
        Self.file_FileDomDataModel = file
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local tableMappingInterface_l:TableMappingInterface = TableMappingInterface(New FileTableMapping.jinit_FileTableMapping(Self.file_FileDomDataModel))
        Local hashMap_l:HashMap = tableMappingInterface_l.toHashMap()
        Return ModDomHelper_S.createNodeWithValueNodes(document_l, "file", hashMap_l)
    End Method
End Type

Type FileDomDataModel_S
    Global jinst:FileDomDataModel_S

    Function jc:FileDomDataModel_S()
        If jinst = Null Then
            jinst = New FileDomDataModel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

