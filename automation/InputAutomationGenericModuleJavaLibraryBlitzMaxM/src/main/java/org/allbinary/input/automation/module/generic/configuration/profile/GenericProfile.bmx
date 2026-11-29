' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses LogUtil BasicArrayList GenericProfileActions DomNodeHelper BasicArrayListD NodeList Node GenericProfileDataWorkerData GenericProfileDataWorkerType ModDomHelper GenericProfileData Document Exception

Type GenericProfile Extends JObject
    Field logUtil_t:LogUtil
    Field name_GenericProfile:String
    Field vector_GenericProfile:BasicArrayList
    Field genericProfileActions_GenericProfile_t:GenericProfileActions

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfile()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericProfile:GenericProfile(node_l:Node)
        Self.jfields_GenericProfile()
        Self.setName(DomNodeHelper_S.getTextNodeValue(node_l))
        Self.vector_GenericProfile = New BasicArrayListD.jinit_BasicArrayListD()
        Local nodeList_l:NodeList = node_l.getChildNodes()
        Self.logUtil_t.putF((("Name: " + Self.getName()) + " Child Nodes: ") + JR.str(nodeList_l.getLength()), Self, "Contructor")
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local profileNode:Node = nodeList_l.item(index)
            If profileNode.getNodeName().compareTo(GenericProfileDataWorkerData_S.jc().NAME) = 0 Then
                Local genericProfileDataWorkerType_l:GenericProfileDataWorkerType = GenericProfileDataWorkerType_S.getInstance(profileNode)
                Self.logUtil_t.putF("Adding GenericProfileDataWorkerType: " + genericProfileDataWorkerType_l.toString(), Self, "Contructor")
                Self.vector_GenericProfile.add(genericProfileDataWorkerType_l)
            End If
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_GenericProfile:GenericProfile(name:String)
        Self.jfields_GenericProfile()
        Self.setName(name)
        Self.vector_GenericProfile = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method getGenericProfileDataWorkerTypeVector:BasicArrayList()
        Return Self.vector_GenericProfile
    End Method
    

    Method add(genericProfileDataWorkerType_l:GenericProfileDataWorkerType)
        If (Not Self.vector_GenericProfile.contains(genericProfileDataWorkerType_l)) Then
            Self.vector_GenericProfile.add(genericProfileDataWorkerType_l)
        End If
    End Method
    

    Method remove(genericProfileDataWorkerType_l:GenericProfileDataWorkerType)
        Self.vector_GenericProfile.remove(genericProfileDataWorkerType_l)
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createTextNode(document_l, GenericProfileData_S.jc().NAME, Self.name_GenericProfile)
        Local size:Int = Self.vector_GenericProfile.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local genericProfileDataWorkerType_l:GenericProfileDataWorkerType = GenericProfileDataWorkerType(Self.vector_GenericProfile.get(index))
            node_l.appendChild(genericProfileDataWorkerType_l.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method getName:String()
        Return Self.name_GenericProfile
    End Method
    

    Method setName(name:String)
        Self.name_GenericProfile = name
    End Method
    

    Method getGenericProfileActions:GenericProfileActions()
        Return Self.genericProfileActions_GenericProfile_t
    End Method
    

    Method setGenericProfileActions(genericProfileActions_l:GenericProfileActions)
        Self.genericProfileActions_GenericProfile_t = genericProfileActions_l
    End Method
End Type

Type GenericProfile_S
    Global jinst:GenericProfile_S

    Function jc:GenericProfile_S()
        If jinst = Null Then
            jinst = New GenericProfile_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

