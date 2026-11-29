' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses BasicTransformer TransformInfoObjectConfigAndManipulatorFactory TransformInfoObjectConfigInterface CustomUriResolver BasicUriResolver URIResolver AbeClientInformationInterface TransformInfoInterface Exception

Type TransformInfoCustomUriTransformer Extends BasicTransformer
    

    Method jinit_TransformInfoCustomUriTransformer:TransformInfoCustomUriTransformer(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_BasicTransformer(abeClientInformation, transformInfoInterface_l)
        Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = TransformInfoObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l))
        Self.setURIResolver(URIResolver(New CustomUriResolver.jinit_CustomUriResolver(transformInfoObjectConfigInterface_l.getImportUriPath(), BasicUriResolver(Self.getURIResolver()))))
        Return Self
    End Method
End Type

Type TransformInfoCustomUriTransformer_S
    Global jinst:TransformInfoCustomUriTransformer_S

    Function jc:TransformInfoCustomUriTransformer_S()
        If jinst = Null Then
            jinst = New TransformInfoCustomUriTransformer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

