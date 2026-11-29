' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses GenericStoreTransformInfoObjectConfig AbeClientInformationInterface TransformInfoInterface Exception Document

Type OverrideStoreTransformInfoObjectConfig Extends GenericStoreTransformInfoObjectConfig
    

    Method jinit_OverrideStoreTransformInfoObjectConfig:OverrideStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l)
        Return Self
    End Method
    

    Method jinit_OverrideStoreTransformInfoObjectConfig:OverrideStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l, document_l)
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method jinit_OverrideStoreTransformInfoObjectConfig:OverrideStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l, name, type_)
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method generate:Document(objectConfigDocument:Document)
        Local newObjectConfigDocument:Document = Super.generate(objectConfigDocument)
        Return newObjectConfigDocument
    End Method
End Type

Type OverrideStoreTransformInfoObjectConfig_S
    Global jinst:OverrideStoreTransformInfoObjectConfig_S

    Function jc:OverrideStoreTransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New OverrideStoreTransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

