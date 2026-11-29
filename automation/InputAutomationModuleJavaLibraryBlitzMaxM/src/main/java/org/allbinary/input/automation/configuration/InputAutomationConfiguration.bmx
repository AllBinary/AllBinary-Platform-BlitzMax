' Generated Code Do Not Modify
' package org.allbinary.input.automation.configuration
' juses LogUtil JList InputAutomationModuleConfiguration Exception File DomDocumentHelper Document FileUtil AbPath StringUtil JAXBContext Marshaller DomDocumentFileHelper FileWrapperUtil XmlAccessType

Type InputAutomationConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field installed_InputAutomationConfiguration:Int
    Field inputAutomationModuleConfigurationList_InputAutomationConfiguration:JList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InputAutomationConfiguration:InputAutomationConfiguration()
        Self.jfields_InputAutomationConfiguration()
        Return Self
    End Method
    

    Method isInstalled:Int()
        Return Self.installed_InputAutomationConfiguration
    End Method
    

    Method setInstalled(installed:Int)
        Self.installed_InputAutomationConfiguration = installed
        Self.logUtil_t.putF("Installed: " + JR.bstr(installed), Self, "setIntalled")
    End Method
    

    Method getInputAutomationModuleConfigurationList:JList()
        Return Self.inputAutomationModuleConfigurationList_InputAutomationConfiguration
    End Method
    

    Method save()
        Local document_l:Document = DomDocumentHelper_S.create()
        Local file_l:File = New File.jinit_File(InputAutomationConfiguration_S.jc().FILENAME)
        FileUtil_S.getInstance().copy(New AbPath.jinit_AbPath(file_l.getAbsolutePath(), StringUtil_S.getInstance().EMPTY_STRING), New AbPath.jinit_AbPath(file_l.getAbsolutePath() + ".bak.xml", StringUtil_S.getInstance().EMPTY_STRING))
        Local jaxbContext_l:JAXBContext = JAXBContext_S.newInstance("InputAutomationConfiguration")
        Local marshaller_l:Marshaller = jaxbContext_l.createMarshaller()
        marshaller_l.setProperty(Marshaller_S.jc().JAXB_FORMATTED_OUTPUT, True)
        marshaller_l.marshal(Self, document_l)
        DomDocumentFileHelper_S.save(FileWrapperUtil_S.wrapFile(file_l), document_l)
    End Method
End Type

Type InputAutomationConfiguration_S
    Global jinst:InputAutomationConfiguration_S
    Field FILENAME:String

    Function jc:InputAutomationConfiguration_S()
        If jinst = Null Then
            jinst = New InputAutomationConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FILENAME = "InputAutomationConfig.xml"
    End Method
    

    Function getFile:File()
        Return New File.jinit_File(InputAutomationConfiguration_S.jc().FILENAME)
    End Function
End Type

