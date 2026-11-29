' Generated Code Do Not Modify
' package org.allbinary.globals
' juses DomNodeInterface StdUtil HashMap UrlGlobalsData ModDomHelper Node Document Exception

Type UrlGlobalsView Extends JObject Implements DomNodeInterface
    

    Method jinit_UrlGlobalsView:UrlGlobalsView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(UrlGlobalsData_S.jc().WEBAPPPATH, _S.jc().URLGLOBALS.getWebappPath())
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, UrlGlobalsData_S.jc().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type UrlGlobalsView_S
    Global jinst:UrlGlobalsView_S

    Function jc:UrlGlobalsView_S()
        If jinst = Null Then
            jinst = New UrlGlobalsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

