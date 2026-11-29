' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses HttpServletRequest AbPathData WorkFlowEntityFactory WorkFlowInterface ServletRequest ServletResponse ServletConfig ServletContext Exception LicensingException WorkFlowData WeblisketSession HashMap PageContext

Type RequestWorkFlowFactory Extends JObject
    

    Method jinit_RequestWorkFlowFactory:RequestWorkFlowFactory()
        Return Self
    End Method
End Type

Type RequestWorkFlowFactory_S
    Global jinst:RequestWorkFlowFactory_S

    Function jc:RequestWorkFlowFactory_S()
        If jinst = Null Then
            jinst = New RequestWorkFlowFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:WorkFlowInterface(request:ServletRequest, response:ServletResponse, servletConfig_l:ServletConfig, servletContext_l:ServletContext)
        Local httpRequest:HttpServletRequest = HttpServletRequest(request)
        Local requestCommand:String = httpRequest.getPathInfo()
        Local index:Int = JR.indexOf(requestCommand, AbPathData_S.getInstance().SEPARATOR)
        Local storeName:String = (requestCommand)[0..index]
        Local requestName:String = (requestCommand)[index..(requestCommand).Length]
        Return WorkFlowEntityFactory_S.getInstance().create2().get(requestName, storeName)
    End Function
    

    Function getInstance:WorkFlowInterface(hashMap_l:HashMap, pageContext_l:PageContext)
        Local workFlowName:String = String(pageContext_l.getRequest().getParameter(WorkFlowData_S.getInstance().NAME))
        Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Local storeName:String = weblisketSession_l.getStoreName()
        Return WorkFlowEntityFactory_S.getInstance().create2().get(workFlowName, storeName)
    End Function
End Type

