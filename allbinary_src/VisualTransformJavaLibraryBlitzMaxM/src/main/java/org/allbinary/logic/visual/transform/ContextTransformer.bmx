' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses BasicTransformer ContextUriResolver BasicUriResolver URIResolver AbeClientInformationInterface TransformInfoInterface Exception

Type ContextTransformer Extends BasicTransformer
    

    Method jinit_ContextTransformer:ContextTransformer(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_BasicTransformer(abeClientInformation, transformInfoInterface_l)
        Self.setURIResolver(URIResolver(New ContextUriResolver.jinit_ContextUriResolver(BasicUriResolver(Self.getURIResolver()))))
        Return Self
    End Method
End Type

Type ContextTransformer_S
    Global jinst:ContextTransformer_S

    Function jc:ContextTransformer_S()
        If jinst = Null Then
            jinst = New ContextTransformer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

