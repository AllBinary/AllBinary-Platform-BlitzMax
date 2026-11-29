' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses StringMaker CommonSeps

Type SqlTypeStrings Extends JObject
    Field CHAR_COLUMN:String
    Field INT_COLUMN:String
    Field MAX_SIZE:String
    Field SIXTY_SIZE:String
    Field NOT_NULL:String
    Field ONE_SIZE:String
    Field TWO_SIZE:String
    Field THREE_SIZE:String
    Field SIX_SIZE:String
    Field ELEVEN_SIZE:String
    Field TWELVE_SIZE:String
    Field ONE_KB_CHAR_COLUMN:String
    Field MAX_CHAR_COLUMN:String
    Field MAX_CHAR_COLUMN_NOT_NULL:String
    Field SIXTY_CHAR_COLUMN_NOT_NULL:String
    Field ONE_CHAR_COLUMN_NOT_NULL:String
    Field SIX_CHAR_COLUMN_NOT_NULL:String
    Field TWELVE_CHAR_COLUMN_NOT_NULL:String
    Field TWO_INT_NOT_NULL:String
    Field THREE_INT_NOT_NULL:String
    Field FOUR_INT_NOT_NULL:String
    Field MAX_INT_NOT_NULL:String
    Field MAX_INT_UNSIGNED:String
    Field MAX_INT_UNSIGNED_NOT_NULL:String
    Field MAX_BIG_INT_NOT_NULL:String
    Field MAX_BIG_INT_UNSIGNED:String
    Field MAX_BIG_INT_UNSIGNED_NOT_NULL:String
    Field MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL:String
    Field LONG_BLOB:String
    Field BLOB:String
    Field BLOB_NOT_NULL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SqlTypeStrings()
        Self.CHAR_COLUMN = "VARCHAR"
        Self.INT_COLUMN = "VARCHAR"
        Self.MAX_SIZE = "(255)"
        Self.SIXTY_SIZE = "(60)"
        Self.NOT_NULL = "NOT NULL"
        Self.ONE_SIZE = "(1)"
        Self.TWO_SIZE = "(2)"
        Self.THREE_SIZE = "(3)"
        Self.SIX_SIZE = "(6)"
        Self.ELEVEN_SIZE = "(11)"
        Self.TWELVE_SIZE = "(12)"
        Self.ONE_KB_CHAR_COLUMN = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append("(1024)").append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.MAX_CHAR_COLUMN = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.MAX_SIZE).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.MAX_CHAR_COLUMN_NOT_NULL = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.MAX_SIZE).append(CommonSeps_S.getInstance().SPACE).append(Self.NOT_NULL).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.SIXTY_CHAR_COLUMN_NOT_NULL = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.SIXTY_SIZE).append(Self.NOT_NULL).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.ONE_CHAR_COLUMN_NOT_NULL = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.ONE_SIZE).append(Self.NOT_NULL).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.SIX_CHAR_COLUMN_NOT_NULL = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.SIX_SIZE).append(Self.NOT_NULL).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.TWELVE_CHAR_COLUMN_NOT_NULL = New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).append(Self.CHAR_COLUMN).append(Self.TWELVE_SIZE).append(Self.NOT_NULL).append(CommonSeps_S.getInstance().COMMA_SEP).toString()
        Self.TWO_INT_NOT_NULL = " INT(2) NOT NULL, "
        Self.THREE_INT_NOT_NULL = " INT(3) NOT NULL, "
        Self.FOUR_INT_NOT_NULL = " INT(4) NOT NULL, "
        Self.MAX_INT_NOT_NULL = " INT(11) NOT NULL, "
        Self.MAX_INT_UNSIGNED = " INT(11) UNSIGNED, "
        Self.MAX_INT_UNSIGNED_NOT_NULL = " INT(11) UNSIGNED NOT NULL, "
        Self.MAX_BIG_INT_NOT_NULL = " BIGINT(19) NOT NULL, "
        Self.MAX_BIG_INT_UNSIGNED = " BIGINT(19) UNSIGNED, "
        Self.MAX_BIG_INT_UNSIGNED_NOT_NULL = " BIGINT(19) UNSIGNED NOT NULL, "
        Self.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
        Self.LONG_BLOB = " LONGBLOB, "
        Self.BLOB = " BLOB, "
        Self.BLOB_NOT_NULL = " BLOB NOT NULL, "
    End Method

    Method jinit_SqlTypeStrings:SqlTypeStrings()
        Self.jfields_SqlTypeStrings()
        Return Self
    End Method
End Type

Type SqlTypeStrings_S
    Global jinst:SqlTypeStrings_S
    Field instance:SqlTypeStrings

    Function jc:SqlTypeStrings_S()
        If jinst = Null Then
            jinst = New SqlTypeStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SqlTypeStrings.jinit_SqlTypeStrings()
    End Method
    

    Function getInstance:SqlTypeStrings()
        Return SqlTypeStrings_S.jc().instance
    End Function
End Type

