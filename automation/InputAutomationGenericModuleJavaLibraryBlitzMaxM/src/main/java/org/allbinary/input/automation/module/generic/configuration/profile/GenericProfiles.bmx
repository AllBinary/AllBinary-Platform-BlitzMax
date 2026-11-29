' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses DomNodeInterface DomDocumentMappingInterface LogUtil HashMap DefaultListModelHelper StdUtil File FileInputStream DomDocumentHelper Document GenericProfilesData NodeList Exception GenericProfileActionData Node GenericProfileData GenericProfile CommonStrings Set FileOutputStream DataOutputStream XmlDocumentHelper

Type GenericProfiles Extends JObject Implements DomNodeInterface, DomDocumentMappingInterface
    Field logUtil_t:LogUtil
    Field hashMap_GenericProfiles_t:HashMap
    Field profilesDefaultListModelHelper_GenericProfiles:DefaultListModelHelper
    Field fileName_GenericProfiles:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfiles()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericProfiles:GenericProfiles(fileName:String)
        Self.jfields_GenericProfiles()
        Self.fileName_GenericProfiles = fileName
        Self.profilesDefaultListModelHelper_GenericProfiles = New DefaultListModelHelper.jinit_DefaultListModelHelper()
        Self.hashMap_GenericProfiles_t = StdUtil_S.getInstance().createHashMap()
        If New File.jinit_File(fileName).isFile() Then
            Local bytes:Int[] = New Int[100000]
            Local idFile:FileInputStream = New FileInputStream.jinit_FileInputStream(fileName)
            Local length:Int = idFile.read(bytes)
            Local data:String = JR.newString(bytes)
            Local endIndex:Int = JR.lastIndexOf(data, Chr(Asc(">")))
            Local document_l:Document = DomDocumentHelper_S.create((data)[0..endIndex + 1])
            Local nodeList_l:NodeList = document_l.getElementsByTagName(GenericProfilesData_S.jc().NAME)
            Self.logUtil_t.putF("Number Of Profiles Specified: " + JR.str(nodeList_l.getLength()), Self, "Contructor")
            If nodeList_l <> Null Then
                Self.initProfiles(nodeList_l.item(0))
            Else
                Throw New Exception.jinit_Exception(GenericProfileActionData_S.jc().NAME + " Name Node Node Children")
            End If
            Self.logUtil_t.putF(("Loaded: " + String(Self.hashMap_GenericProfiles_t.size())) + " Configuration Profile Actions", Self, "Contructor")
        Else
            Self.logUtil_t.putF("No Generic Profile: " + fileName, Self, "Contructor")
        End If
        Self.getDefaultListModelHelper().initDefaultModelList()
        Return Self
    End Method
    

    Method initProfiles(node_l:Node)
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local profileNameNode:Node = nodeList_l.item(index)
            If profileNameNode.getNodeName().compareTo(GenericProfileData_S.jc().NAME) = 0 Then
                Local genericProfile_l:GenericProfile = New GenericProfile.jinit_GenericProfile(profileNameNode)
                Self.hashMap_GenericProfiles_t.put(genericProfile_l.getName(), genericProfile_l)
                Self.getDefaultListModelHelper().add(genericProfile_l.getName())
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getDefaultListModelHelper:DefaultListModelHelper()
        Return Self.profilesDefaultListModelHelper_GenericProfiles
    End Method
    

    Method get:GenericProfile(name:String)
        Local genericProfile_l:GenericProfile = GenericProfile(Self.hashMap_GenericProfiles_t.get(name))
        If genericProfile_l = Null Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF((("No Generic Profile Named: " + name) + " availability was: ") + JR.str(Self.hashMap_GenericProfiles_t), Self, commonStrings_l.GET)
        End If
        Return genericProfile_l
    End Method
    

    Method add(name:String)
        Self.hashMap_GenericProfiles_t.put(name, New GenericProfile.jinit_GenericProfile(name))
        Self.getDefaultListModelHelper().add(name)
        Self.getDefaultListModelHelper().initDefaultModelList()
        Self.save()
    End Method
    

    Method remove(name:String)
        Self.hashMap_GenericProfiles_t.remove(name)
        Self.getDefaultListModelHelper().remove(name)
        Self.getDefaultListModelHelper().initDefaultModelList()
        Self.save()
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfilesData_S.jc().NAME)
        Local set_l:Set = Self.hashMap_GenericProfiles_t.keySet()
        Local nameArray:Object[] = set_l.toArray()
        Local size:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local genericProfile_l:GenericProfile = GenericProfile(Self.hashMap_GenericProfiles_t.get(String(nameArray[index])))
            node_l.appendChild(genericProfile_l.toXmlNode(document_l))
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
    

    Method save()
        Local idFile:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(Self.fileName_GenericProfiles)
        Local idOutData:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(idFile)
        Local documentString:String = XmlDocumentHelper_S.toString(Self.toXmlDoc())
        idOutData.writeBytes(documentString)
    End Method
End Type

Type GenericProfiles_S
    Global jinst:GenericProfiles_S
    Field DEFAULT_PROFILES_PATH:String
    Field DEFAULT_PROFILE_ACTIONS_PATH:String
    Field DEFAULT_FILE:String

    Function jc:GenericProfiles_S()
        If jinst = Null Then
            jinst = New GenericProfiles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DEFAULT_PROFILES_PATH = "./modules/configs/profiles/"
        Self.DEFAULT_PROFILE_ACTIONS_PATH = GenericProfiles_S.jc().DEFAULT_PROFILES_PATH + "actions/"
        Self.DEFAULT_FILE = GenericProfiles_S.jc().DEFAULT_PROFILES_PATH + "profiles.xml"
    End Method
End Type

