' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses

Type PersistanceStrings Extends JObject
    Field SAVING:String
    Field NUMBER_OF_RECORDS:String
    Field LOADING_ID:String
    Field LOAD_ALL:String
    Field DELETING_WITH_ID:String
    Field CLOSING_RECORDSTORE:String
    Field NOT_SAVING:String
    Field ERROR_LOADING:String
    Field ERROR_LOADING_ID:String
    Field ID:String
    Field GAME_ACTION_INPUT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PersistanceStrings()
        Self.SAVING = "Saving: "
        Self.NUMBER_OF_RECORDS = "Number of records: "
        Self.LOADING_ID = "Loading data with id: "
        Self.LOAD_ALL = "loadAll"
        Self.DELETING_WITH_ID = "Deleting data with id: "
        Self.CLOSING_RECORDSTORE = "Closing RecordStore"
        Self.NOT_SAVING = "Not Saving: "
        Self.ERROR_LOADING = "Error Loading gameActionInput: "
        Self.ERROR_LOADING_ID = "Error Loading id: "
        Self.ID = " id: "
        Self.GAME_ACTION_INPUT = " GameActionInput: "
    End Method

    Method jinit_PersistanceStrings:PersistanceStrings()
        Self.jfields_PersistanceStrings()
        Return Self
    End Method
End Type

Type PersistanceStrings_S
    Global jinst:PersistanceStrings_S
    Field instance:PersistanceStrings

    Function jc:PersistanceStrings_S()
        If jinst = Null Then
            jinst = New PersistanceStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PersistanceStrings.jinit_PersistanceStrings()
    End Method
    

    Function getInstance:PersistanceStrings()
        Return PersistanceStrings_S.jc().instance
    End Function
End Type

