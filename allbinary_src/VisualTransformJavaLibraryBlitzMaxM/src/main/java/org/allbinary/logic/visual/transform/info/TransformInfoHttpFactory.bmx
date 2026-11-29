' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses LogUtil WeblisketSession StringValidationUtil TransformInfoHttpContext TransformInfoInterface StoreFrontFactory StoreFrontInterface Exception TransformInfoHttpStore LogConfigTypes LogConfigTypeFactory CommonStrings HashMap PageContext

Type TransformInfoHttpFactory Extends JObject
    

    Method jinit_TransformInfoHttpFactory:TransformInfoHttpFactory()
        Return Self
    End Method
End Type

Type TransformInfoHttpFactory_S
    Global jinst:TransformInfoHttpFactory_S

    Function jc:TransformInfoHttpFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformInfoInterface(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(propertiesHashMap, pageContext_l)
            If (Not StringValidationUtil_S.getInstance().isEmpty(weblisketSession_l.getStoreName())) Then
                Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(weblisketSession_l.getStoreName())
                If storeFrontInterface_l <> Null Then
                    Return TransformInfoInterface(New TransformInfoHttpStore.jinit_TransformInfoHttpStore(storeFrontInterface_l, propertiesHashMap, pageContext_l))
                Else
                    Throw New Exception.jinit_Exception("No StoreFront with: " + weblisketSession_l.getStoreName())
                End If
            Else
                Return TransformInfoInterface(New TransformInfoHttpContext.jinit_TransformInfoHttpContext(propertiesHashMap, pageContext_l))
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "TransformInfoFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Function
End Type

