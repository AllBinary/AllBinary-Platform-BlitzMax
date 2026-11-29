' Generated Code Do Not Modify
' package org.allbinary.business.time.created
' juses DomNodeInterface TimeCreated DomNodeHelper Node ModDomHelper EntryData Document Exception

Type TimeCreatedView Extends JObject Implements DomNodeInterface
    Field timeCreated_TimeCreatedView_t:TimeCreated
    

    Method jinit_TimeCreatedView:TimeCreatedView(timeCreated_l:TimeCreated)
        Self.setTimeCreated(timeCreated_l)
        Return Self
    End Method
    

    Method jinit_TimeCreatedView:TimeCreatedView(node_l:Node)
        Self.setTimeCreated(New TimeCreated.jinit_TimeCreated(DomNodeHelper_S.getTextNodeValue(node_l)))
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return ModDomHelper_S.createTextNode(document_l, EntryData_S.getInstance().TIMECREATED, Self.getTimeCreated().toString())
    End Method
    

    Method getTimeCreated:TimeCreated()
        Return Self.timeCreated_TimeCreatedView_t
    End Method
    

    Method setTimeCreated(timeCreated_l:TimeCreated)
        Self.timeCreated_TimeCreatedView_t = timeCreated_l
    End Method
End Type

Type TimeCreatedView_S
    Global jinst:TimeCreatedView_S

    Function jc:TimeCreatedView_S()
        If jinst = Null Then
            jinst = New TimeCreatedView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

