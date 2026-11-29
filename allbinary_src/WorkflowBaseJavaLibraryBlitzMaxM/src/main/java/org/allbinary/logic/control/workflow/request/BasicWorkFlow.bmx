' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow.request
' juses LogUtil CommonStrings Document StringUtil DomDocumentHelper WorkFlowData Node WeblisketSession RequestParams HashMap PageContext Exception StoreFrontData BasicArrayListD BasicArrayList XmlDocumentHelper Calendar JLong StdUtil EntryData Set ModDomHelper LogConfigTypes LogConfigTypeFactory JBoolean StringMaker

Type BasicWorkFlow Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field workFlowDoc_BasicWorkFlow:Document
    Field workFlowName_BasicWorkFlow:String
    Field storeName_BasicWorkFlow:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWorkFlow()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_BasicWorkFlow:BasicWorkFlow()
        Self.jfields_BasicWorkFlow()
        Self.workFlowName_BasicWorkFlow = StringUtil_S.getInstance().EMPTY_STRING
        Self.workFlowDoc_BasicWorkFlow = DomDocumentHelper_S.create()
        Local workFlowNode:Node = Self.workFlowDoc_BasicWorkFlow.createElement(WorkFlowData_S.getInstance().WORKFLOW)
        Self.workFlowDoc_BasicWorkFlow.appendChild(workFlowNode)
        Return Self
    End Method
    

    Method jinit_BasicWorkFlow:BasicWorkFlow(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jfields_BasicWorkFlow()
        Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.storeName_BasicWorkFlow = weblisketSession_l.getStoreName()
        Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(pageContext_l).toHashMap()
        Self.workFlowName_BasicWorkFlow = String(requestHashMap.get(WorkFlowData_S.getInstance().NAME))
        Self.workFlowDoc_BasicWorkFlow = DomDocumentHelper_S.create(String(requestHashMap.get(WorkFlowData_S.getInstance().DATA)))
        Return Self
    End Method
    

    Method jinit_BasicWorkFlow:BasicWorkFlow(hashMap_l:HashMap)
        Self.jfields_BasicWorkFlow()
        Self.workFlowName_BasicWorkFlow = String(hashMap_l.get(WorkFlowData_S.getInstance().NAME))
        Self.storeName_BasicWorkFlow = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        Self.workFlowDoc_BasicWorkFlow = DomDocumentHelper_S.create(String(hashMap_l.get(WorkFlowData_S.getInstance().DATA)))
        Return Self
    End Method
    

    Method getName:String()
        Return Self.workFlowName_BasicWorkFlow
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_BasicWorkFlow
    End Method
    

    Method getKey:Object()
        Return Self.getName()
    End Method
    

    Method toVector:BasicArrayList()
        Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        values.add(Self.workFlowName_BasicWorkFlow)
        values.add(Self.storeName_BasicWorkFlow)
        values.add(XmlDocumentHelper_S.toString(Self.workFlowDoc_BasicWorkFlow))
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.add(time)
        values.add(time)
        Return values
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(WorkFlowData_S.getInstance().NAME, Self.workFlowName_BasicWorkFlow)
        hashMap_l.put(StoreFrontData_S.getInstance().NAME, Self.storeName_BasicWorkFlow)
        hashMap_l.put(WorkFlowData_S.getInstance().DATA, XmlDocumentHelper_S.toString(Self.workFlowDoc_BasicWorkFlow))
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        hashMap_l.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local hashMap_l:HashMap = Self.toHashMap()
            Local keySet:Set = hashMap_l.keySet()
            Local node_l:Node = document_l.createElement(WorkFlowData_S.getInstance().WORKFLOW)
            Local nameArray:Object[] = keySet.toArray()
            Local size:Int = nameArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local name:String = String(nameArray[index])
                Local value:String = String(hashMap_l.get(name))
                node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                    index :+ 1
                Wend
            End If
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method toXmlDoc:Document()
        Try
            Return Self.workFlowDoc_BasicWorkFlow
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlDoc()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            Local returnBoolean:JBoolean = JBoolean_S.jc().TRUE_
            If Self.workFlowName_BasicWorkFlow = Null Then
                returnBoolean = JBoolean_S.jc().FALSE_
            End If
            Return returnBoolean
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If Self.workFlowName_BasicWorkFlow = Null Then
                stringBuffer.append("No WorkFlow name specified.")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
End Type

Type BasicWorkFlow_S
    Global jinst:BasicWorkFlow_S

    Function jc:BasicWorkFlow_S()
        If jinst = Null Then
            jinst = New BasicWorkFlow_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

