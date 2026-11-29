' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses GenericProfileDataWorkerTypeInterface StdUtil HashMap SavedCaptureGenericProfileDataWorkerType InputImageType ModDomHelper GenericProfileDataWorkerData Node Document Exception DomNodeHelper

Type GenericProfileDataWorkerType Extends JObject Implements GenericProfileDataWorkerTypeInterface
    Field name_GenericProfileDataWorkerType:String
    

    Method jinit_GenericProfileDataWorkerType:GenericProfileDataWorkerType(name:String)
        Self.setName(name)
        GenericProfileDataWorkerType_S.jc().hashMap_t.put(Self.getName(), Self)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_GenericProfileDataWorkerType
    End Method
    

    Method setName(name:String)
        Self.name_GenericProfileDataWorkerType = name
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createTextNode(document_l, GenericProfileDataWorkerData_S.jc().NAME, Self.name_GenericProfileDataWorkerType)
        Return node_l
    End Method
    

    Method toString:String()
        Return ("GenericProfileDataWorkerType: " + Self.getName())
    End Method
End Type

Type GenericProfileDataWorkerType_S
    Global jinst:GenericProfileDataWorkerType_S
    Field hashMap_t:HashMap
    Field SAVED_CAPTURE:GenericProfileDataWorkerType
    Field SCREEN_CAPTURE:GenericProfileDataWorkerType
    Field COMPARISON:GenericProfileDataWorkerType
    Field MOTION:GenericProfileDataWorkerType

    Function jc:GenericProfileDataWorkerType_S()
        If jinst = Null Then
            jinst = New GenericProfileDataWorkerType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashMap_t = StdUtil_S.getInstance().createHashMap()
        Self.SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType_S.jc().SAVED_CAPTURE
        Self.SCREEN_CAPTURE = New GenericProfileDataWorkerType.jinit_GenericProfileDataWorkerType("Screen " + InputImageType_S.jc().CAPTURE.getName())
        Self.COMPARISON = New GenericProfileDataWorkerType.jinit_GenericProfileDataWorkerType(InputImageType_S.jc().COMPARISON.getName())
        Self.MOTION = New GenericProfileDataWorkerType.jinit_GenericProfileDataWorkerType(InputImageType_S.jc().MOTION.getName())
    End Method
    

    Function getInstance:GenericProfileDataWorkerType(node_l:Node)
        Local name:String = DomNodeHelper_S.getTextNodeValue(node_l)
        Return GenericProfileDataWorkerType(GenericProfileDataWorkerType_S.jc().hashMap_t.get(name))
    End Function
End Type

