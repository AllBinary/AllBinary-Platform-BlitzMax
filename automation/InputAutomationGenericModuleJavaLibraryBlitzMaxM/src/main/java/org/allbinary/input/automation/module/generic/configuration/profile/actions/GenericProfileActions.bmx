' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses DomNodeInterface DomDocumentMappingInterface GenericProfiles LogUtil CommonDataFileStrings GenericProfileActionsJPanel DefaultListModelHelper HashMap Exception AbPath FileInputStream FileOutputStream DataOutputStream XmlDocumentHelper File DomDocumentHelper Document GenericProfileActionsData NodeList Node GenericProfileActionData GenericProfileAction StdUtil Set

Type GenericProfileActions Extends JObject Implements DomNodeInterface, DomDocumentMappingInterface
    Field logUtil_t:LogUtil
    Field commonFileStrings_GenericProfileActions:CommonDataFileStrings
    Field name_GenericProfileActions:String
    Field genericProfileActionsJPanel_GenericProfileActions_t:GenericProfileActionsJPanel
    Field actionsDefaultListModelHelper_GenericProfileActions:DefaultListModelHelper
    Field hashMap_GenericProfileActions_t:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileActions()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonFileStrings_GenericProfileActions = CommonDataFileStrings_S.getInstance()
    End Method
    

    Method jinit_GenericProfileActions:GenericProfileActions(genericProfileActionsJPanel_l:GenericProfileActionsJPanel, name:String)
        Self.jfields_GenericProfileActions()
        Self.setName(name)
        Self.init(genericProfileActionsJPanel_l)
        Self.load()
        Return Self
    End Method
    

    Method jinit_GenericProfileActions:GenericProfileActions(genericProfileActionsJPanel_l:GenericProfileActionsJPanel, abPath_l:AbPath, name:String)
        Self.jfields_GenericProfileActions()
        Self.setName(name)
        Self.init(genericProfileActionsJPanel_l)
        Self.load()
        Return Self
    End Method
    

    Method jinit_GenericProfileActions:GenericProfileActions(genericProfileActionsJPanel_l:GenericProfileActionsJPanel, fileInputStream_l:FileInputStream, name:String)
        Self.jfields_GenericProfileActions()
        Self.setName(name)
        Self.init(genericProfileActionsJPanel_l)
        Self.fileInit(fileInputStream_l)
        Return Self
    End Method
    

    Method init(genericProfileActionsJPanel_l:GenericProfileActionsJPanel)
        Self.setGenericProfileActionsJPanel(genericProfileActionsJPanel_l)
        Self.actionsDefaultListModelHelper_GenericProfileActions = New DefaultListModelHelper.jinit_DefaultListModelHelper()
        Self.setHashMap(New HashMap.jinit_HashMap())
    End Method
    

    Method save()
        Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream((GenericProfileActions_S.jc().DEFAULT_PROFILE_ACTIONS_PATH + Self.getName()) + Self.commonFileStrings_GenericProfileActions._XML)
        Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
        idOutData.writeBytes(XmlDocumentHelper_S.toString(Self.toXmlDoc()))
    End Method
    

    Method getFile:File(name:String)
        Local fileName:String = (GenericProfileActions_S.jc().DEFAULT_PROFILE_ACTIONS_PATH + name) + Self.commonFileStrings_GenericProfileActions._XML
        Return New File.jinit_File(fileName)
    End Method
    

    Method load()
        Local file_l:File = Self.getFile(Self.getName())
        If file_l.isFile() Then
            Local idFile:FileInputStream = New FileInputStream.jinit_FileInputStream(file_l)
            Self.fileInit(idFile)
        Else
            Self.logUtil_t.putF("No Profile: " + JR.str(file_l.getAbsolutePath()), Self, "Contructor")
        End If
    End Method
    

    Method fileInit(fileInputStream_l:FileInputStream)
        Local bytes:Int[] = New Int[100000]
        Local length:Int = fileInputStream_l.read(bytes)
        Local data:String = JR.newString(bytes)
        Local endIndex:Int = JR.lastIndexOf(data, Chr(Asc(">")))
        Local document_l:Document = DomDocumentHelper_S.create((data)[0..endIndex + 1])
        Local nameNodeList:NodeList = document_l.getElementsByTagName(GenericProfileActionsData_S.jc().NAME)
        Self.logUtil_t.putF("Number Of Profiles Specified: " + JR.str(nameNodeList.getLength()), Self, "Contructor")
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nameNodeList.getLength()
            Local node_l:Node = nameNodeList.item(index)
            Local nodeList_l:NodeList = node_l.getChildNodes()
            If nodeList_l <> Null Then
                Self.initActions(nodeList_l)
            Else
                Throw New Exception.jinit_Exception(GenericProfileActionData_S.jc().NAME + " Name Node Node Children")
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF(("Loaded: " + String(Self.getHashMap().size())) + " Configuration Profile Action(s)", Self, "Contructor")
        Self.getDefaultListModelHelper().initDefaultModelList()
    End Method
    

    Method initActions(nodeList_l:NodeList)
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < nodeList_l.getLength()
            Local actionNode:Node = nodeList_l.item(index)
            If actionNode <> Null Then
                Local genericConfigurationProfileAction:GenericProfileAction = New GenericProfileAction.jinit_GenericProfileAction(Self.getGenericProfileActionsJPanel().getGenericProfileActionJPanel(), actionNode)
                Self.getHashMap().put(genericConfigurationProfileAction.getName(), genericConfigurationProfileAction)
                Self.getDefaultListModelHelper().add(genericConfigurationProfileAction.getName())
            Else
                Throw New Exception.jinit_Exception(GenericProfileActionData_S.jc().NAME + " Node Null")
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getDefaultListModelHelper:DefaultListModelHelper()
        Return Self.actionsDefaultListModelHelper_GenericProfileActions
    End Method
    

    Method getAction:GenericProfileAction(string__l:String)
        Return GenericProfileAction(Self.getHashMap().get(string__l))
    End Method
    

    Method add(name:String)
        Local genericProfileAction_l:GenericProfileAction = New GenericProfileAction.jinit_GenericProfileAction(name)
        Self.getHashMap().put(genericProfileAction_l.getName(), genericProfileAction_l)
        Self.getDefaultListModelHelper().add(genericProfileAction_l.getName())
        Self.getDefaultListModelHelper().initDefaultModelList()
        Self.save()
    End Method
    

    Method remove(name:String)
        Self.getHashMap().remove(name)
        Self.getDefaultListModelHelper().remove(name)
        Self.getDefaultListModelHelper().initDefaultModelList()
        Self.save()
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionsData_S.jc().NAME)
        Local set_l:Set = Self.getHashMap().keySet()
        Local actionNameArray:Object[] = set_l.toArray()
        Local size:Int = actionNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local nextActionName:String = String(actionNameArray[index])
            Local nextGenericProfileAction:GenericProfileAction = GenericProfileAction(Self.getAction(nextActionName))
            node_l.appendChild(nextGenericProfileAction.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method toXmlDoc:Document()
        Local document_l:Document = DomDocumentHelper_S.create()
        Local node_l:Node = Self.toXmlNode(document_l)
        document_l.appendChild(node_l)
        Return document_l
    End Method
    

    Method getGenericProfileActionsJPanel:GenericProfileActionsJPanel()
        Return Self.genericProfileActionsJPanel_GenericProfileActions_t
    End Method
    

    Method setGenericProfileActionsJPanel(genericProfileActionsJPanel_l:GenericProfileActionsJPanel)
        Self.genericProfileActionsJPanel_GenericProfileActions_t = genericProfileActionsJPanel_l
    End Method
    

    Method getHashMap:HashMap()
        Return Self.hashMap_GenericProfileActions_t
    End Method
    

    Method setHashMap(hashMap_l:HashMap)
        Self.hashMap_GenericProfileActions_t = hashMap_l
    End Method
    

    Method getName:String()
        Return Self.name_GenericProfileActions
    End Method
    

    Method setName(name:String)
        Self.name_GenericProfileActions = name
    End Method
End Type

Type GenericProfileActions_S
    Global jinst:GenericProfileActions_S
    Field DEFAULT_PROFILE_ACTIONS_PATH:String

    Function jc:GenericProfileActions_S()
        If jinst = Null Then
            jinst = New GenericProfileActions_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DEFAULT_PROFILE_ACTIONS_PATH = GenericProfiles_S.jc().DEFAULT_PROFILES_PATH + "actions/"
    End Method
End Type

