' Generated Code Do Not Modify
' package org.allbinary.business.time.modified
' juses DomNodeInterface TimeLastModified DomNodeHelper Node ModDomHelper EntryData Document Exception

Type TimeLastModifiedView Extends JObject Implements DomNodeInterface
    Field timeLastModified_TimeLastModifiedView_t:TimeLastModified
    

    Method jinit_TimeLastModifiedView:TimeLastModifiedView(timeLastModified_l:TimeLastModified)
        Self.setTimeLastModified(timeLastModified_l)
        Return Self
    End Method
    

    Method jinit_TimeLastModifiedView:TimeLastModifiedView(node_l:Node)
        Self.setTimeLastModified(New TimeLastModified.jinit_TimeLastModified(DomNodeHelper_S.getTextNodeValue(node_l)))
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return ModDomHelper_S.createTextNode(document_l, EntryData_S.getInstance().TIMECREATED, Self.getTimeLastModified().toString())
    End Method
    

    Method getTimeLastModified:TimeLastModified()
        Return Self.timeLastModified_TimeLastModifiedView_t
    End Method
    

    Method setTimeLastModified(timeLastModified_l:TimeLastModified)
        Self.timeLastModified_TimeLastModifiedView_t = timeLastModified_l
    End Method
End Type

Type TimeLastModifiedView_S
    Global jinst:TimeLastModifiedView_S

    Function jc:TimeLastModifiedView_S()
        If jinst = Null Then
            jinst = New TimeLastModifiedView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

