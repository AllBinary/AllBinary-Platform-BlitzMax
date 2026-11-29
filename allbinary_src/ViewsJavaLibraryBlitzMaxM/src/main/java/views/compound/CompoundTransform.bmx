' Generated Code Do Not Modify
' package views.compound
' juses AbTransformer LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface StoreUriResolver BasicUriResolver URIResolver CompoundContextTransformInfoObjectConfig LogConfigTypes LogConfigTypeFactory InputStream TransformInfoInterface Exception

Type CompoundTransform Extends AbTransformer
    ' logUtil is the field of AbTransformer
    Field abeClientInformation_CompoundTransform:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompoundTransform()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_CompoundTransform = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_CompoundTransform:CompoundTransform(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_AbTransformer(transformInfoInterface_l)
        Self.jfields_CompoundTransform()
        Self.setURIResolver(URIResolver(New StoreUriResolver.jinit_StoreUriResolver(Self.getTransformInfoInterface(), BasicUriResolver(Self.getURIResolver()))))
        Local objectConfig:CompoundContextTransformInfoObjectConfig = New CompoundContextTransformInfoObjectConfig.jinit_CompoundContextTransformInfoObjectConfig(Self.abeClientInformation_CompoundTransform, Self.getTransformInfoInterface(), Self.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("~nObjectConfig: ~n" + objectConfig.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Local templateInputStream:InputStream = objectConfig.createInputStream()
        Self.setInputStream(templateInputStream)
        Return Self
    End Method
End Type

Type CompoundTransform_S
    Global jinst:CompoundTransform_S

    Function jc:CompoundTransform_S()
        If jinst = Null Then
            jinst = New CompoundTransform_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

