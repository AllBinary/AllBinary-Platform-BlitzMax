' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses TransformInfoObjectConfigAndManipulatorFactoryBase LogUtil CryptFileReader TransformInfoObjectConfigData DomDocumentHelper LogConfigTypes LogConfigTypeFactory Exception TransformInfoObjectConfigInterface AbeClientInformationInterface TransformInfoInterface AbPath StringValidationUtil TransformInfoObjectConfig GenericStoreTransformInfoObjectConfig Document

Type TransformInfoObjectConfigAndManipulatorFactory Extends TransformInfoObjectConfigAndManipulatorFactoryBase
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigAndManipulatorFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoObjectConfigAndManipulatorFactory:TransformInfoObjectConfigAndManipulatorFactory()
        Self.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase()
        Self.jfields_TransformInfoObjectConfigAndManipulatorFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, objectConfigFileAbPath:AbPath)
        Try
            Local data:String = New CryptFileReader.jinit_CryptFileReader(TransformInfoObjectConfigData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_S.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath)
            Return Self.getInstance(abeClientInformation, transformInfoInterface_l, DomDocumentHelper_S.create(data))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory_S.getInstance(), Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Try
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If (transformInfoInterface_l <> Null) And (Not stringValidationUtil_l.isEmpty(transformInfoInterface_l.getStoreName())) Then
                Return TransformInfoObjectConfigInterface(New GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l))
            Else
                Return TransformInfoObjectConfigInterface(New TransformInfoObjectConfig.jinit_TransformInfoObjectConfig(transformInfoInterface_l))
            End If
        Catch e:Exception
            Local error:String = "Failed To Get Instance: "
            If transformInfoInterface_l <> Null Then
                error = error + transformInfoInterface_l.getName()
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory_S.getInstance(), Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Try
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            If (transformInfoInterface_l <> Null) And (Not stringValidationUtil_l.isEmpty(transformInfoInterface_l.getStoreName())) Then
                Return TransformInfoObjectConfigInterface(New GenericStoreTransformInfoObjectConfig.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l, document_l))
            Else
                Return TransformInfoObjectConfigInterface(New TransformInfoObjectConfig.jinit_TransformInfoObjectConfig(transformInfoInterface_l, document_l))
            End If
        Catch e:Exception
            Local error:String = "Failed To Get Instance: "
            If transformInfoInterface_l <> Null Then
                error = error + transformInfoInterface_l.getName()
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory_S.getInstance(), "getInstance(document)", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TransformInfoObjectConfigAndManipulatorFactory_S
    Global jinst:TransformInfoObjectConfigAndManipulatorFactory_S
    Field instance:TransformInfoObjectConfigAndManipulatorFactory

    Function jc:TransformInfoObjectConfigAndManipulatorFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigAndManipulatorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectConfigAndManipulatorFactory.jinit_TransformInfoObjectConfigAndManipulatorFactory()
    End Method
    

    Function getInstance:TransformInfoObjectConfigAndManipulatorFactory()
        Return TransformInfoObjectConfigAndManipulatorFactory_S.jc().instance
    End Function
End Type

