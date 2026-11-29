' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses LogUtil TransformInfoObjectConfigData CryptFileReader TransformInfoObjectConfig DomDocumentHelper CommonStrings LogConfigTypes LogConfigTypeFactory Exception TransformInfoObjectConfigInterface TransformInfoInterface AbPath

Type TransformInfoObjectConfigNoManipulationFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigNoManipulationFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoObjectConfigNoManipulationFactory:TransformInfoObjectConfigNoManipulationFactory()
        Self.jfields_TransformInfoObjectConfigNoManipulationFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(transformInfoInterface_l:TransformInfoInterface, objectConfigFileAbPath:AbPath)
        Try
            Local transformInfoObjectConfigData_l:TransformInfoObjectConfigData = TransformInfoObjectConfigData_S.getInstance()
            Local data:String = New CryptFileReader.jinit_CryptFileReader(transformInfoObjectConfigData_l.UNCRYPTED_EXTENSION, transformInfoObjectConfigData_l.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath)
            Return New TransformInfoObjectConfig.jinit_TransformInfoObjectConfig(transformInfoInterface_l, DomDocumentHelper_S.create(data))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Could Not Load Object Config", Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TransformInfoObjectConfigNoManipulationFactory_S
    Global jinst:TransformInfoObjectConfigNoManipulationFactory_S
    Field instance:TransformInfoObjectConfigNoManipulationFactory

    Function jc:TransformInfoObjectConfigNoManipulationFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigNoManipulationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectConfigNoManipulationFactory.jinit_TransformInfoObjectConfigNoManipulationFactory()
    End Method
    

    Function getInstance:TransformInfoObjectConfigNoManipulationFactory()
        Return TransformInfoObjectConfigNoManipulationFactory_S.jc().instance
    End Function
End Type

