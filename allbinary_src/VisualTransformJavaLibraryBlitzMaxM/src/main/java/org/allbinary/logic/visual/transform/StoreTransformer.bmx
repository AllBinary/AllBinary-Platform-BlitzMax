' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses BasicTransformer StoreUriResolver BasicUriResolver URIResolver AbeClientInformationInterface TransformInfoInterface Exception

Type StoreTransformer Extends BasicTransformer
    

    Method jinit_StoreTransformer:StoreTransformer(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_BasicTransformer(abeClientInformation, transformInfoInterface_l)
        Self.setURIResolver(URIResolver(New StoreUriResolver.jinit_StoreUriResolver(Self.getTransformInfoInterface(), BasicUriResolver(Self.getURIResolver()))))
        Return Self
    End Method
End Type

Type StoreTransformer_S
    Global jinst:StoreTransformer_S

    Function jc:StoreTransformer_S()
        If jinst = Null Then
            jinst = New StoreTransformer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

