' Generated Code Do Not Modify
' package org.allbinary.business.entry
' juses

Type EntryData Extends JObject
    Field ID:String
    Field ENCRYPTION:String
    Field TIMECREATED:String
    Field LASTMODIFIED:String
    Field DEFAULT_:String
    Field SPECIAL:String
    Field ENABLE:String
    Field YES:String
    Field NO:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EntryData()
        Self.ID = "ENTRY_ID"
        Self.ENCRYPTION = "ENTRY_ENCRYPTION"
        Self.TIMECREATED = "ENTRY_TIMECREATED"
        Self.LASTMODIFIED = "ENTRY_LASTMODIFIED"
        Self.DEFAULT_ = "ENTRY_DEFAULT"
        Self.SPECIAL = "ENTRY_SPECIAL"
        Self.ENABLE = "ENTRY_ENABLE"
        Self.YES = "Yes"
        Self.NO = "No"
    End Method
    

    Method jinit_EntryData:EntryData()
        Self.jfields_EntryData()
        Return Self
    End Method
End Type

Type EntryData_S
    Global jinst:EntryData_S
    Field instance:EntryData

    Function jc:EntryData_S()
        If jinst = Null Then
            jinst = New EntryData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EntryData.jinit_EntryData()
    End Method
    

    Function getInstance:EntryData()
        Return EntryData_S.jc().instance
    End Function
End Type

