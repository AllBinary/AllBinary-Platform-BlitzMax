' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.configuration
' juses LogUtil CommonStrings InputAutomationModuleFactoryInterface Exception AbeClientInformationInterface Node NodeList InputAutomationData DomSearchHelper DynamicObjectData DomNodeHelper AbeFactory RuntimeException InputAutomationModuleData ModDomHelper Document XmlAccessType

Type InputAutomationModuleConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_InputAutomationModuleConfiguration_t:CommonStrings
    Field className_InputAutomationModuleConfiguration:String
    Field name_InputAutomationModuleConfiguration:String
    Field inputAutomationModuleInterface_InputAutomationModuleConfiguration:InputAutomationModuleFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InputAutomationModuleConfiguration_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleConfiguration:InputAutomationModuleConfiguration()
        Self.jfields_InputAutomationModuleConfiguration()
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfiguration:InputAutomationModuleConfiguration(abeClientInformation:AbeClientInformationInterface, node_l:Node)
        Self.jfields_InputAutomationModuleConfiguration()
        Self.init(abeClientInformation, node_l)
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfiguration:InputAutomationModuleConfiguration(abeClientInformation:AbeClientInformationInterface, name:String, className:String)
        Self.jfields_InputAutomationModuleConfiguration()
        Self.setName(name)
        Self.setClassName(className)
        Self.init(abeClientInformation)
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfiguration:InputAutomationModuleConfiguration(inputAutomationModuleInterface:InputAutomationModuleFactoryInterface)
        Self.jfields_InputAutomationModuleConfiguration()
        Self.setInputAutomationModuleInterface(inputAutomationModuleInterface)
        Self.setClassName(JR.className(Self.inputAutomationModuleInterface_InputAutomationModuleConfiguration))
        Return Self
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface, node_l:Node)
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If nodeList_l <> Null Then
            Local classNameNode:Node = DomSearchHelper_S.getNode(DynamicObjectData_S.jc().NAME, nodeList_l)
            If classNameNode <> Null Then
                Self.setClassName(DomNodeHelper_S.getTextNodeValue(classNameNode))
                Self.init(abeClientInformation)
            Else
                Self.logUtil_t.putF("Class Node Null", Self, Self.commonStrings_InputAutomationModuleConfiguration_t.INIT)
            End If
        Else
            Self.logUtil_t.putF(InputAutomationData_S.jc().NAME + " Node Has No Children", Self, "Contructor")
        End If
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface)
        Try
            Self.logUtil_t.putF("Name: " + Self.getName(), Self, Self.commonStrings_InputAutomationModuleConfiguration_t.INIT)
            Self.logUtil_t.putF("ClassName: " + Self.className_InputAutomationModuleConfiguration, Self, Self.commonStrings_InputAutomationModuleConfiguration_t.INIT)
            Self.setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface(AbeFactory_S.getInstance().getInstance().getInstance(abeClientInformation, Self.getClassName())))
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_InputAutomationModuleConfiguration_t.EXCEPTION, Self, Self.commonStrings_InputAutomationModuleConfiguration_t.INIT, e)
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
    End Method
    

    Method toDomNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(InputAutomationModuleData_S.jc().NAME)
        Local classNameNode:Node = ModDomHelper_S.createTextNode(document_l, DynamicObjectData_S.jc().NAME, Self.getClassName())
        node_l.appendChild(classNameNode)
        Return node_l
    End Method
    

    Method getName:String()
        Return Self.name_InputAutomationModuleConfiguration
    End Method
    

    Method setName(name:String)
        Self.logUtil_t.putF("Name: " + name, Self, "setName")
        Self.name_InputAutomationModuleConfiguration = name
    End Method
    

    Method getClassName:String()
        Return Self.className_InputAutomationModuleConfiguration
    End Method
    

    Method setClassName(className:String)
        Self.logUtil_t.putF("ClassName : " + className, Self, "setClassName")
        Self.className_InputAutomationModuleConfiguration = className
    End Method
    

    Method getInputAutomationModuleInterface:InputAutomationModuleFactoryInterface()
        Return Self.inputAutomationModuleInterface_InputAutomationModuleConfiguration
    End Method
    

    Method setInputAutomationModuleInterface(inputAutomationModuleInterface:InputAutomationModuleFactoryInterface)
        Self.logUtil_t.putF("InputAutomationModuleFactoryInterface : " + JR.str(inputAutomationModuleInterface), Self, "setInputAutomationModuleInterface")
        Self.inputAutomationModuleInterface_InputAutomationModuleConfiguration = inputAutomationModuleInterface
        Self.setName(Self.inputAutomationModuleInterface_InputAutomationModuleConfiguration.getName())
    End Method
End Type

Type InputAutomationModuleConfiguration_S
    Global jinst:InputAutomationModuleConfiguration_S

    Function jc:InputAutomationModuleConfiguration_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

