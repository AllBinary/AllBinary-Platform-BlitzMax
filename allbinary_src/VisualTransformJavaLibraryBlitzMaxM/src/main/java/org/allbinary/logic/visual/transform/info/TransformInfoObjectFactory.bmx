' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses LogUtil LogConfigTypes LogConfigTypeFactory CommonStrings TransformInfoInterface AbeFactory TransformInterface Exception StringMaker LicensingException AbeClientInformationInterface

Type TransformInfoObjectFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoObjectFactory:TransformInfoObjectFactory()
        Self.jfields_TransformInfoObjectFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.putF("Creating View: " + transformInfoInterface_l.getName(), Self, commonStrings_l.GET_INSTANCE)
            End If
            Local params:Object[] = New Object[1]
            Local classes:String[] = New String[1]
            classes[0] = "TransformInfoInterface"
            params[0] = transformInfoInterface_l
            Local anyType:TransformInterface = TransformInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l.getObjectFile(), classes, params))
            If anyType = Null Then
                If transformInfoInterface_l <> Null Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("~nNo Such View Name: ")
                    stringBuffer.append(transformInfoInterface_l.getName())
                    stringBuffer.append("~nNo Such View Object: ")
                    stringBuffer.append(transformInfoInterface_l.getObjectFile())
                    Throw New Exception.jinit_Exception(stringBuffer.toString())
                Else
                    Throw New Exception.jinit_Exception("No Such View Object since transformInfo is null")
                End If
            End If
            Return anyType
        Catch e:LicensingException
            Local error:String = "Failed To Get Instance: "
            If transformInfoInterface_l <> Null Then
                error = error + transformInfoInterface_l.getName()
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(error, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        Catch e:Exception
            Local error:String = "Failed To Get Instance: "
            If transformInfoInterface_l <> Null Then
                error = error + transformInfoInterface_l.getName()
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(error, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TransformInfoObjectFactory_S
    Global jinst:TransformInfoObjectFactory_S
    Field instance:TransformInfoObjectFactory

    Function jc:TransformInfoObjectFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectFactory.jinit_TransformInfoObjectFactory()
    End Method
    

    Function getInstance:TransformInfoObjectFactory()
        Return TransformInfoObjectFactory_S.jc().instance
    End Function
End Type

