' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.configuration
' juses LogUtil HashMap FileInputStream DomDocumentHelper Document NewInputAutomationModulesData NodeList InputAutomationModuleData Node InputAutomationModuleConfiguration AbeClientInformationInterface File Exception JList

Type InputAutomationModuleConfigurations Extends JObject
    Field logUtil_t:LogUtil
    Field hashMap_InputAutomationModuleConfigurations_t:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleConfigurations()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleConfigurations:InputAutomationModuleConfigurations(abeClientInformation:AbeClientInformationInterface, file_l:File)
        Self.jfields_InputAutomationModuleConfigurations()
        Self.setHashMap(New HashMap.jinit_HashMap())
        Local bytes:Int[] = New Int[100000]
        Local idFile:FileInputStream = New FileInputStream.jinit_FileInputStream(file_l)
        Local length:Int = idFile.read(bytes)
        Local data:String = JR.newString(bytes)
        Local endIndex:Int = JR.lastIndexOf(data, Chr(Asc(">")))
        Local document_l:Document = DomDocumentHelper_S.create((data)[0..endIndex + 1])
        Local nodeList_l:NodeList = document_l.getElementsByTagName(NewInputAutomationModulesData_S.jc().NAME)
        If nodeList_l.getLength() > 0 Then
            Local nameNodeList:NodeList = document_l.getElementsByTagName(InputAutomationModuleData_S.jc().NAME)
            Self.logUtil_t.putF("Number Of Module(s) Specified: " + JR.str(nameNodeList.getLength()), Self, "Contructor")
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nameNodeList.getLength()
                Local node_l:Node = nameNodeList.item(index)
                Self.add(New InputAutomationModuleConfiguration.jinit_InputAutomationModuleConfiguration(abeClientInformation, node_l))
                    index :+ 1
                Wend
            End If
        End If
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfigurations:InputAutomationModuleConfigurations(abeClientInformation:AbeClientInformationInterface, document_l:Document)
        Self.jfields_InputAutomationModuleConfigurations()
        Self.setHashMap(New HashMap.jinit_HashMap())
        Local nameNodeList:NodeList = document_l.getElementsByTagName(InputAutomationModuleData_S.jc().NAME)
        Self.logUtil_t.putF("Number Of Module(s) Specified: " + JR.str(nameNodeList.getLength()), Self, "Contructor")
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < nameNodeList.getLength()
            Local node_l:Node = nameNodeList.item(index)
            Self.add(New InputAutomationModuleConfiguration.jinit_InputAutomationModuleConfiguration(abeClientInformation, node_l))
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfigurations:InputAutomationModuleConfigurations(inputAutomationModuleConfigurationList:JList)
        Self.jfields_InputAutomationModuleConfigurations()
        Self.setHashMap(New HashMap.jinit_HashMap())
        Local size:Int = inputAutomationModuleConfigurationList.size()
        Local inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            inputAutomationModuleConfiguration_l = inputAutomationModuleConfigurationList.get(index)
            Self.add(inputAutomationModuleConfiguration_l)
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_InputAutomationModuleConfigurations:InputAutomationModuleConfigurations()
        Self.jfields_InputAutomationModuleConfigurations()
        Self.setHashMap(New HashMap.jinit_HashMap())
        Return Self
    End Method
    

    Method add(inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration)
        Self.getHashMap().put(inputAutomationModuleConfiguration_l.getClassName(), inputAutomationModuleConfiguration_l)
    End Method
    

    Method remove(inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration)
        Self.getHashMap().remove(inputAutomationModuleConfiguration_l.getClassName())
    End Method
    

    Method getHashMap:HashMap()
        Return Self.hashMap_InputAutomationModuleConfigurations_t
    End Method
    

    Method setHashMap(hashMap_l:HashMap)
        Self.hashMap_InputAutomationModuleConfigurations_t = hashMap_l
    End Method
End Type

Type InputAutomationModuleConfigurations_S
    Global jinst:InputAutomationModuleConfigurations_S

    Function jc:InputAutomationModuleConfigurations_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleConfigurations_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

