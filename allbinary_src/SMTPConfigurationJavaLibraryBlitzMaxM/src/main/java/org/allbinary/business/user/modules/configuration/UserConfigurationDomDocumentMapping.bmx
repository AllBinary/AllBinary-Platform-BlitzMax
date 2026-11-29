' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses DomDocumentMappingInterface UserConfigurationInterface DomDocumentHelper Document UserConfigurationView Node Exception XmlDocumentHelper

Type UserConfigurationDomDocumentMapping Extends JObject Implements DomDocumentMappingInterface
    Field userConfigurationInterface_UserConfigurationDomDocumentMapping_t:UserConfigurationInterface
    

    Method jinit_UserConfigurationDomDocumentMapping:UserConfigurationDomDocumentMapping(userConfigurationInterface_l:UserConfigurationInterface)
        Self.userConfigurationInterface_UserConfigurationDomDocumentMapping_t = userConfigurationInterface_l
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Local document_l:Document = DomDocumentHelper_S.create()
        Local node_l:Node = New UserConfigurationView.jinit_UserConfigurationView(Self.userConfigurationInterface_UserConfigurationDomDocumentMapping_t).toXmlNode(document_l)
        document_l.appendChild(node_l)
        Return document_l
    End Method
    

    Method toDomDocumentString:String()
        Return XmlDocumentHelper_S.toString(Self.toXmlDoc())
    End Method
End Type

Type UserConfigurationDomDocumentMapping_S
    Global jinst:UserConfigurationDomDocumentMapping_S

    Function jc:UserConfigurationDomDocumentMapping_S()
        If jinst = Null Then
            jinst = New UserConfigurationDomDocumentMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

