' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer
' juses LogUtil LogConfigTypes LogConfigTypeFactory CustomizerUtil BasicArrayList TransformInfo StringUtil AbeClientInformationInterface TransformInfoInterface Exception TransformGeneratorUtil

Type StoreCustomizerComponentUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreCustomizerComponentUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreCustomizerComponentUtil:StoreCustomizerComponentUtil()
        Self.jfields_StoreCustomizerComponentUtil()
        Return Self
    End Method
    

    Method generate:String(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Generating Modified Views For: " + transformInfoInterface_l.getName(), Self, "generateModifiedViews()")
        End If
        Local customizerUtil_l:CustomizerUtil = CustomizerUtil_S.getInstance()
        Local allCustomizedViews:BasicArrayList = customizerUtil_l.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface_l)
        Local size:Int = allCustomizedViews.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local nextTransformInfoInterface:TransformInfo = TransformInfo(allCustomizedViews.get(index))
            Local allViewsToBeModified:BasicArrayList = customizerUtil_l.getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface_l, nextTransformInfoInterface)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("View or component that was modified by a Customizer: " + nextTransformInfoInterface.getName(), Self, "generateModifiedViews()")
            End If
            Self.generate(abeClientInformation, transformInfoInterface_l, allViewsToBeModified)
                index :+ 1
            Wend
        End If
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method generate(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, allViewsToBeModifiedVector:BasicArrayList)
        Local customizerUtil_l:CustomizerUtil = CustomizerUtil_S.getInstance()
        Local size:Int = allViewsToBeModifiedVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local nextTransformInfoInterface:TransformInfo = TransformInfo(allViewsToBeModifiedVector.get(index))
            Local specifiedTransformInfoInterface:TransformInfoInterface = customizerUtil_l.getTransformInfoInterfaceToCustomize(transformInfoInterface_l, nextTransformInfoInterface)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Retrieved: " + specifiedTransformInfoInterface.getName(), Self, "generateModifiedViews()")
            End If
            TransformGeneratorUtil_S.getInstance().generate(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type StoreCustomizerComponentUtil_S
    Global jinst:StoreCustomizerComponentUtil_S
    Field instance:StoreCustomizerComponentUtil

    Function jc:StoreCustomizerComponentUtil_S()
        If jinst = Null Then
            jinst = New StoreCustomizerComponentUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreCustomizerComponentUtil.jinit_StoreCustomizerComponentUtil()
    End Method
    

    Function getInstance:StoreCustomizerComponentUtil()
        Return StoreCustomizerComponentUtil_S.jc().instance
    End Function
End Type

