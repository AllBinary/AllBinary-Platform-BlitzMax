' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses LogUtil HashMap DefaultListModelHelper HelpSetListener StdUtil Collection Iterator InputAutomationModuleConfiguration InputAutomationModuleConfigurations Exception InputAutomationModuleFactoryInterface HelpSet JavaHelpSetNotifier HelpSetEvent ListModel CommonStrings

Type InputAutomationModuleFactoryFactory Extends JObject
    Field logUtil_t:LogUtil
    Field hashMap_InputAutomationModuleFactoryFactory_t:HashMap
    Field defaultListModelHelper_InputAutomationModuleFactoryFactory_t:DefaultListModelHelper
    Field helpSetListenerInterface_InputAutomationModuleFactoryFactory:HelpSetListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleFactoryFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleFactoryFactory:InputAutomationModuleFactoryFactory(inputAutomationModuleConfigurations_l:InputAutomationModuleConfigurations, helpSetListenerInterface:HelpSetListener)
        Self.jfields_InputAutomationModuleFactoryFactory()
        Self.helpSetListenerInterface_InputAutomationModuleFactoryFactory = helpSetListenerInterface
        Self.defaultListModelHelper_InputAutomationModuleFactoryFactory_t = New DefaultListModelHelper.jinit_DefaultListModelHelper()
        Self.hashMap_InputAutomationModuleFactoryFactory_t = StdUtil_S.getInstance().createHashMap()
        Local collection_l:Collection = inputAutomationModuleConfigurations_l.getHashMap().values()
        Local iterator_l:Iterator = collection_l.iterator()
        Local inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration
        #jl1
        While iterator_l.hasNext()
            inputAutomationModuleConfiguration_l = InputAutomationModuleConfiguration(iterator_l.next_())
            Self.add(inputAutomationModuleConfiguration_l)
        Wend
        Self.defaultListModelHelper_InputAutomationModuleFactoryFactory_t.initDefaultModelList()
        Self.logUtil_t.putF(((("Loaded " + String(Self.hashMap_InputAutomationModuleFactoryFactory_t.size())) + "/") + JR.str(Self.defaultListModelHelper_InputAutomationModuleFactoryFactory_t.getListModel().getSize())) + " Input Automation Modules", Self, "Contructor")
        Return Self
    End Method
    

    Method add(inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration)
        Local inputAutomationModuleInterface:InputAutomationModuleFactoryInterface = inputAutomationModuleConfiguration_l.getInputAutomationModuleInterface()
        Self.hashMap_InputAutomationModuleFactoryFactory_t.put(inputAutomationModuleConfiguration_l.getName(), inputAutomationModuleInterface)
        Self.defaultListModelHelper_InputAutomationModuleFactoryFactory_t.add(inputAutomationModuleConfiguration_l.getName())
        Local helpSet_l:HelpSet = inputAutomationModuleInterface.getHelpSet()
        If (Not JavaHelpSetNotifier_S.isNotified(helpSet_l)) Then
            Local helpSetEvent_l:HelpSetEvent = New HelpSetEvent.jinit_HelpSetEvent(Self, helpSet_l, HelpSetEvent_S.jc().HELPSET_ADDED)
            Self.helpSetListenerInterface_InputAutomationModuleFactoryFactory.helpSetAdded(helpSetEvent_l)
        End If
    End Method
    

    Method getListModel:ListModel()
        Return ListModel(Self.defaultListModelHelper_InputAutomationModuleFactoryFactory_t.getListModel())
    End Method
    

    Method getInstance:InputAutomationModuleFactoryInterface(moduleName:String)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF("Getting Module: " + moduleName, Self, commonStrings_l.GET_INSTANCE)
        Local inputAutomationModuleFactoryInterface_l:InputAutomationModuleFactoryInterface = InputAutomationModuleFactoryInterface(Self.hashMap_InputAutomationModuleFactoryFactory_t.get(moduleName))
        If inputAutomationModuleFactoryInterface_l = Null Then
            Self.logUtil_t.putF(("Module: " + moduleName) + " was null", Self, commonStrings_l.GET_INSTANCE)
        End If
        Return inputAutomationModuleFactoryInterface_l
    End Method
End Type

Type InputAutomationModuleFactoryFactory_S
    Global jinst:InputAutomationModuleFactoryFactory_S

    Function jc:InputAutomationModuleFactoryFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleFactoryFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

