' Generated Code Do Not Modify
' package org.allbinary.input.automation.configuration
' juses LogUtil InputAutomationConfiguration CommonStrings File JAXBContext Unmarshaller StreamSource FileInputStream JAXBElement JList InputAutomationModuleConfiguration AbeClientInformationInterface Exception

Type InputAutomationConfigurationFactory Extends JObject
    Field logUtil_t:LogUtil
    Field inputAutomationConfiguration_t:InputAutomationConfiguration

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationConfigurationFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.inputAutomationConfiguration_t = Null
    End Method
    

    Method jinit_InputAutomationConfigurationFactory:InputAutomationConfigurationFactory()
        Self.jfields_InputAutomationConfigurationFactory()
        Return Self
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local INPUT_AUTOMATION_CONFIGURATION:String = "InputAutomationConfiguration"
        Local file_l:File = InputAutomationConfiguration_S.getFile()
        If file_l.isFile() Then
            logUtil_l.putF("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings_l.INIT)
            Local jaxbContext_l:JAXBContext = JAXBContext_S.newInstance("InputAutomationConfiguration")
            Local unmarshaller_l:Unmarshaller = jaxbContext_l.createUnmarshaller()
            Local root:JAXBElement = unmarshaller_l.unmarshal(New StreamSource.jinit_StreamSource(New FileInputStream.jinit_FileInputStream(file_l)), "InputAutomationConfiguration")
            Self.inputAutomationConfiguration_t = jcast_InputAutomationConfigurationFactory_inputautomationconfiguration(root.getValue())
            Local inputAutomationModuleConfigurationList:JList = Self.inputAutomationConfiguration_t.getInputAutomationModuleConfigurationList()
            logUtil_l.putF((("isInstalled: " + JR.bstr(Self.inputAutomationConfiguration_t.isInstalled())) + " inputAutomationModuleConfigurationList: ") + JR.str(inputAutomationModuleConfigurationList), INPUT_AUTOMATION_CONFIGURATION, commonStrings_l.INIT)
            If inputAutomationModuleConfigurationList <> Null Then
                Local size:Int = inputAutomationModuleConfigurationList.size()
                Local inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    inputAutomationModuleConfiguration_l = inputAutomationModuleConfigurationList.get(index)
                    inputAutomationModuleConfiguration_l.init(abeClientInformation)
                        index :+ 1
                    Wend
                End If
            End If
            logUtil_l.putF("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings_l.INIT)
        Else
            logUtil_l.putF("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings_l.INIT)
            Self.inputAutomationConfiguration_t = New InputAutomationConfiguration.jinit_InputAutomationConfiguration()
        End If
    End Method
End Type

Type InputAutomationConfigurationFactory_S
    Global jinst:InputAutomationConfigurationFactory_S
    Field instance:InputAutomationConfigurationFactory

    Function jc:InputAutomationConfigurationFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationConfigurationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputAutomationConfigurationFactory.jinit_InputAutomationConfigurationFactory()
    End Method
    

    Function getInstance:InputAutomationConfigurationFactory()
        Return InputAutomationConfigurationFactory_S.jc().instance
    End Function
End Type

Function jcast_InputAutomationConfigurationFactory_inputautomationconfiguration:InputAutomationConfiguration(o:Object)
    Return InputAutomationConfiguration(o)
End Function

