' Generated Code Do Not Modify
' package taghelpers
' juses TransformInterface LogUtil CommonStrings ServiceClientInformationInterfaceFactory AbeClientInformationInterface TransformFactory HashMap PageContext Exception LogConfigTypes LogConfigTypeFactory Document TransformInfoInterface TransformDocumentInterface

Type ViewHelper Extends JObject Implements TransformInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation_ViewHelper:AbeClientInformationInterface
    Field componentInterface_ViewHelper:TransformInterface
    Field NO_TYPE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ViewHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.abeClientInformation_ViewHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
        Self.NO_TYPE = 0
    End Method
    

    Method jinit_ViewHelper:ViewHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jfields_ViewHelper()
        Self.componentInterface_ViewHelper = TransformFactory_S.getInstance().getInstance(Self.abeClientInformation_ViewHelper, hashMap_l, pageContext_l)
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return Self.NO_TYPE
    End Method
    

    Method view:String()
        Try
            Return Self.componentInterface_ViewHelper.view()
        Catch e:Exception
            Local error:String = "Failed to View: "
            If Self.componentInterface_ViewHelper <> Null Then
                error :+ JR.className(Self.componentInterface_ViewHelper)
            Else
                error :+ "Unknown"
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method toXmlDoc:Document()
        Try
            Throw New Exception.jinit_Exception("Hmm: " + JR.str(Self.componentInterface_ViewHelper.getTransformDocumentInterface().getDoc()))
        Catch e:Exception
            Local error:String = "Failed to View: "
            If Self.componentInterface_ViewHelper <> Null Then
                error :+ JR.className(Self.componentInterface_ViewHelper)
            Else
                error :+ "Unknown"
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getViewObject:TransformInterface()
        Return Self.componentInterface_ViewHelper
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.componentInterface_ViewHelper.getTransformInfoInterface()
    End Method
    

    Method getTransformDocumentInterface:TransformDocumentInterface()
        Return Null
    End Method
    

    Method setTransformDocumentInterface(viewDocumentInterface:TransformDocumentInterface)
        Return
    End Method
End Type

Type ViewHelper_S
    Global jinst:ViewHelper_S

    Function jc:ViewHelper_S()
        If jinst = Null Then
            jinst = New ViewHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

