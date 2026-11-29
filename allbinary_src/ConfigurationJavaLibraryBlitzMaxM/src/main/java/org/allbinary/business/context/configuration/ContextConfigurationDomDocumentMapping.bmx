' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses DomDocumentMappingInterface ContextConfigurationInterface DomDocumentHelper Document ContextConfigurationView Node Exception XmlDocumentHelper

Type ContextConfigurationDomDocumentMapping Extends JObject Implements DomDocumentMappingInterface
    Field contextConfigurationInterface_ContextConfigurationDomDocumentMapping_t:ContextConfigurationInterface
    

    Method jinit_ContextConfigurationDomDocumentMapping:ContextConfigurationDomDocumentMapping(contextConfigurationInterface_l:ContextConfigurationInterface)
        Self.contextConfigurationInterface_ContextConfigurationDomDocumentMapping_t = contextConfigurationInterface_l
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Local document_l:Document = DomDocumentHelper_S.create()
        Local node_l:Node = New ContextConfigurationView.jinit_ContextConfigurationView(Self.contextConfigurationInterface_ContextConfigurationDomDocumentMapping_t).toXmlNode(document_l)
        document_l.appendChild(node_l)
        Return document_l
    End Method
    

    Method toDomDocumentString:String()
        Return XmlDocumentHelper_S.toString(Self.toXmlDoc())
    End Method
End Type

Type ContextConfigurationDomDocumentMapping_S
    Global jinst:ContextConfigurationDomDocumentMapping_S

    Function jc:ContextConfigurationDomDocumentMapping_S()
        If jinst = Null Then
            jinst = New ContextConfigurationDomDocumentMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

