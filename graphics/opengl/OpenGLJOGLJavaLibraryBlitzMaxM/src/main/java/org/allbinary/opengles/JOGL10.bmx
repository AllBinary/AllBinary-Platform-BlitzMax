' Generated Code Do Not Modify
' package org.allbinary.opengles
' juses GL10 GL2 GLU GL Buffer IntBuffer FloatBuffer

Type JOGL10 Extends JObject Implements GL10
    Field RED:String
    Field GREEN:String
    Field BLUE:String
    Field ALPHA:String
    Field PNAME:String
    Field _PNAME:String
    Field PARAM:String
    Field PARAMS:String
    Field LIGHT:String
    Field FACE:String
    Field TARGET:String
    Field gl10_JOGL10:GL2
    Field glu_t:GLU
    Field GL_LINE:Int
    Field GL_QUAD_STRIP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_JOGL10()
        Self.RED = "red: "
        Self.GREEN = " green: "
        Self.BLUE = " blue: "
        Self.ALPHA = " alpha: "
        Self.PNAME = "pname: "
        Self._PNAME = " pname: "
        Self.PARAM = " param: "
        Self.PARAMS = " params: "
        Self.LIGHT = "light: "
        Self.FACE = "face: "
        Self.TARGET = "target: "
    End Method
    

    Method jinit_JOGL10:JOGL10(gl_l:GL, gl2_l:GL2)
        Self.jfields_JOGL10()
        Self.gl10_JOGL10 = gl2_l
        Self.glu_t = GLU_S.createGLU(Self.gl10_JOGL10)
        Self.GL_LINE = GL2_S.jc().GL_LINE
        Self.GL_QUAD_STRIP = GL2_S.jc().GL_QUAD_STRIP
        Return Self
    End Method
    

    Method getJOGLGL:GL2()
        Return Self.gl10_JOGL10
    End Method
    

    Method glActiveTexture(texture:Int)
        Self.gl10_JOGL10.glActiveTexture(texture)
    End Method
    

    Method glAlphaFunc(func:Int, ref:Float)
        Self.gl10_JOGL10.glAlphaFunc(func, ref)
    End Method
    

    Method glBindTexture(target:Int, texture:Int)
        Self.gl10_JOGL10.glBindTexture(target, texture)
    End Method
    

    Method glBlendFunc(sfactor:Int, dfactor:Int)
        Self.gl10_JOGL10.glBlendFunc(sfactor, dfactor)
    End Method
    

    Method glClear(mask:Int)
        Self.gl10_JOGL10.glClear(mask)
    End Method
    

    Method glClearColor(red:Float, green:Float, blue:Float, alpha:Float)
        Self.gl10_JOGL10.glClearColor(red, green, blue, alpha)
    End Method
    

    Method glClearDepthf(depth:Float)
        Self.gl10_JOGL10.glClearDepthf(depth)
    End Method
    

    Method glClearStencil(s:Int)
        Self.gl10_JOGL10.glClearStencil(s)
    End Method
    

    Method glClientActiveTexture(texture:Int)
        Self.gl10_JOGL10.glClientActiveTexture(texture)
    End Method
    

    Method glColor4f(red:Float, green:Float, blue:Float, alpha:Float)
        Self.gl10_JOGL10.glColor4f(red, green, blue, alpha)
    End Method
    

    Method glColorMask(red:Int, green:Int, blue:Int, alpha:Int)
        Self.gl10_JOGL10.glColorMask(red, green, blue, alpha)
    End Method
    

    Method glColorPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Self.gl10_JOGL10.glColorPointer(size, type_, stride, pointer)
    End Method
    

    Method glCompressedTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, imageSize:Int, data:Buffer)
        Self.gl10_JOGL10.glCompressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data)
    End Method
    

    Method glCompressedTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, imageSize:Int, data:Buffer)
        Self.gl10_JOGL10.glCompressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data)
    End Method
    

    Method glCopyTexImage2D(target:Int, level:Int, internalformat:Int, x:Int, y:Int, width:Int, height:Int, border:Int)
        Self.gl10_JOGL10.glCopyTexImage2D(target, level, internalformat, x, y, width, height, border)
    End Method
    

    Method glCopyTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, x:Int, y:Int, width:Int, height:Int)
        Self.gl10_JOGL10.glCopyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height)
    End Method
    

    Method glCullFace(mode:Int)
        Self.gl10_JOGL10.glCullFace(mode)
    End Method
    

    Method glDeleteTextures(n:Int, textures:Int[], offset:Int)
        Self.gl10_JOGL10.glDeleteTextures(n, textures, offset)
    End Method
    

    Method glDeleteTextures(n:Int, textures:IntBuffer)
        Self.gl10_JOGL10.glDeleteTextures(n, textures)
    End Method
    

    Method glDepthFunc(func:Int)
        Self.gl10_JOGL10.glDepthFunc(func)
    End Method
    

    Method glDepthMask(flag:Int)
        Self.gl10_JOGL10.glDepthMask(flag)
    End Method
    

    Method glDepthRangef(zNear:Float, zFar:Float)
        Self.gl10_JOGL10.glDepthRangef(zNear, zFar)
    End Method
    

    Method glDisable(cap:Int)
        Self.gl10_JOGL10.glDisable(cap)
    End Method
    

    Method glDisableClientState(array:Int)
        Self.gl10_JOGL10.glDisableClientState(array)
    End Method
    

    Method glDrawArrays(mode:Int, first:Int, count:Int)
        Self.gl10_JOGL10.glDrawArrays(mode, first, count)
    End Method
    

    Method glDrawElements(mode:Int, count:Int, type_:Int, indices:Buffer)
        Self.gl10_JOGL10.glDrawElements(mode, count, type_, indices)
    End Method
    

    Method glEnable(cap:Int)
        Self.gl10_JOGL10.glEnable(cap)
    End Method
    

    Method glEnableClientState(array:Int)
        Self.gl10_JOGL10.glEnableClientState(array)
    End Method
    

    Method glFinish()
        Self.gl10_JOGL10.glFinish()
    End Method
    

    Method glFlush()
        Self.gl10_JOGL10.glFlush()
    End Method
    

    Method glFogf(pname:Int, param:Float)
        Self.gl10_JOGL10.glFogf(pname, param)
    End Method
    

    Method glFogfv(pname:Int, params:Float[], offset:Int)
        Self.gl10_JOGL10.glFogfv(pname, params, offset)
    End Method
    

    Method glFogfv(pname:Int, params:FloatBuffer)
        Self.gl10_JOGL10.glFogfv(pname, params)
    End Method
    

    Method glFrontFace(mode:Int)
        Self.gl10_JOGL10.glFrontFace(mode)
    End Method
    

    Method glFrustumf(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
        Self.gl10_JOGL10.glFrustumf(left, right, bottom, top, zNear, zFar)
    End Method
    

    Method glGenTextures(n:Int, textures:Int[], offset:Int)
        Self.gl10_JOGL10.glGenTextures(n, textures, offset)
    End Method
    

    Method glGenTextures(n:Int, textures:IntBuffer)
        Self.gl10_JOGL10.glGenTextures(n, textures)
    End Method
    

    Method glGetError:Int()
        Return Self.gl10_JOGL10.glGetError()
    End Method
    

    Method glGetIntegerv(pname:Int, params:Int[], offset:Int)
        Self.gl10_JOGL10.glGetIntegerv(pname, params, offset)
    End Method
    

    Method glGetIntegerv(pname:Int, params:IntBuffer)
        Self.gl10_JOGL10.glGetIntegerv(pname, params)
    End Method
    

    Method glGetString:String(name:Int)
        Return Self.gl10_JOGL10.glGetString(name)
    End Method
    

    Method glHint(target:Int, mode:Int)
        Self.gl10_JOGL10.glHint(target, mode)
    End Method
    

    Method glLightModelf(pname:Int, param:Float)
        Self.gl10_JOGL10.glLightModelf(pname, param)
    End Method
    

    Method glLightModelfv(pname:Int, params:Float[], offset:Int)
        Self.gl10_JOGL10.glLightModelfv(pname, params, offset)
    End Method
    

    Method glLightModelfv(pname:Int, params:FloatBuffer)
        Self.gl10_JOGL10.glLightModelfv(pname, params)
    End Method
    

    Method glLightf(light:Int, pname:Int, param:Float)
        Self.gl10_JOGL10.glLightf(light, pname, param)
    End Method
    

    Method glLightfv(light:Int, pname:Int, params:Float[], offset:Int)
        Self.gl10_JOGL10.glLightfv(light, pname, params, offset)
    End Method
    

    Method glLightfv(light:Int, pname:Int, params:FloatBuffer)
        Self.gl10_JOGL10.glLightfv(light, pname, params)
    End Method
    

    Method glLineWidth(width:Float)
        Self.gl10_JOGL10.glLineWidth(width)
    End Method
    

    Method glLoadIdentity()
        Self.gl10_JOGL10.glLoadIdentity()
    End Method
    

    Method glLoadMatrixf(m:Float[], offset:Int)
        Self.gl10_JOGL10.glLoadMatrixf(m, offset)
    End Method
    

    Method glLoadMatrixf(m:FloatBuffer)
        Self.gl10_JOGL10.glLoadMatrixf(m)
    End Method
    

    Method glLogicOp(opcode:Int)
        Self.gl10_JOGL10.glLogicOp(opcode)
    End Method
    

    Method glMaterialf(face:Int, pname:Int, param:Float)
        Self.gl10_JOGL10.glMaterialf(face, pname, param)
    End Method
    

    Method glMaterialfv(face:Int, pname:Int, params:Float[], offset:Int)
        Self.gl10_JOGL10.glMaterialfv(face, pname, params, offset)
    End Method
    

    Method glMaterialfv(face:Int, pname:Int, params:FloatBuffer)
        Self.gl10_JOGL10.glMaterialfv(face, pname, params)
    End Method
    

    Method glMatrixMode(mode:Int)
        Self.gl10_JOGL10.glMatrixMode(mode)
    End Method
    

    Method glMultMatrixf(m:Float[], offset:Int)
        Self.gl10_JOGL10.glMultMatrixf(m, offset)
    End Method
    

    Method glMultMatrixf(m:FloatBuffer)
        Self.gl10_JOGL10.glMultMatrixf(m)
    End Method
    

    Method glMultiTexCoord4f(target:Int, s:Float, t:Float, r:Float, q:Float)
        Self.gl10_JOGL10.glMultiTexCoord4f(target, s, t, r, q)
    End Method
    

    Method glNormal3f(nx:Float, ny:Float, nz:Float)
        Self.gl10_JOGL10.glNormal3f(nx, ny, nz)
    End Method
    

    Method glNormalPointer(type_:Int, stride:Int, pointer:Buffer)
        Self.gl10_JOGL10.glNormalPointer(type_, stride, pointer)
    End Method
    

    Method glOrthof(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
        Self.gl10_JOGL10.glOrthof(left, right, bottom, top, zNear, zFar)
    End Method
    

    Method glPixelStorei(pname:Int, param:Int)
        Self.gl10_JOGL10.glPixelStorei(pname, param)
    End Method
    

    Method glPointSize(size:Float)
        Self.gl10_JOGL10.glPointSize(size)
    End Method
    

    Method glPolygonOffset(factor:Float, units:Float)
        Self.gl10_JOGL10.glPolygonOffset(factor, units)
    End Method
    

    Method glPopMatrix()
        Self.gl10_JOGL10.glPopMatrix()
    End Method
    

    Method glPushMatrix()
        Self.gl10_JOGL10.glPushMatrix()
    End Method
    

    Method glReadPixels(x:Int, y:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
        Self.gl10_JOGL10.glReadPixels(x, y, width, height, format, type_, pixels)
    End Method
    

    Method glRotatef(angle:Float, x:Float, y:Float, z:Float)
        Self.gl10_JOGL10.glRotatef(angle, x, y, z)
    End Method
    

    Method glRotatex(angle:Int, x:Int, y:Int, z:Int)
        Self.gl10_JOGL10.glRotatef(angle, x, y, z)
    End Method
    

    Method glSampleCoverage(value:Float, invert:Int)
        Self.gl10_JOGL10.glSampleCoverage(value, invert)
    End Method
    

    Method glScalef(x:Float, y:Float, z:Float)
        Self.gl10_JOGL10.glScalef(x, y, z)
    End Method
    

    Method glScalex(x:Int, y:Int, z:Int)
        Self.gl10_JOGL10.glScalef(x, y, z)
    End Method
    

    Method glScissor(x:Int, y:Int, width:Int, height:Int)
        Self.gl10_JOGL10.glScissor(x, y, width, height)
    End Method
    

    Method glShadeModel(mode:Int)
        Self.gl10_JOGL10.glShadeModel(mode)
    End Method
    

    Method glStencilFunc(func:Int, ref:Int, mask:Int)
        Self.gl10_JOGL10.glStencilFunc(func, ref, mask)
    End Method
    

    Method glStencilMask(mask:Int)
        Self.gl10_JOGL10.glStencilMask(mask)
    End Method
    

    Method glStencilOp(fail:Int, zfail:Int, zpass:Int)
        Self.gl10_JOGL10.glStencilOp(fail, zfail, zpass)
    End Method
    

    Method glTexCoordPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Self.gl10_JOGL10.glTexCoordPointer(size, type_, stride, pointer)
    End Method
    

    Method glTexEnvf(target:Int, pname:Int, param:Float)
        Self.gl10_JOGL10.glTexEnvf(target, pname, param)
    End Method
    

    Method glTexEnvfv(target:Int, pname:Int, params:Float[], offset:Int)
        Self.gl10_JOGL10.glTexEnvfv(target, pname, params, offset)
    End Method
    

    Method glTexEnvfv(target:Int, pname:Int, params:FloatBuffer)
        Self.gl10_JOGL10.glTexEnvfv(target, pname, params)
    End Method
    

    Method glTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, format:Int, type_:Int, pixels:Buffer)
        Self.gl10_JOGL10.glTexImage2D(target, level, internalformat, width, height, border, format, type_, pixels)
    End Method
    

    Method glTexParameterf(target:Int, pname:Int, param:Float)
        Self.gl10_JOGL10.glTexParameterf(target, pname, param)
    End Method
    

    Method glTexParameteri(target:Int, pname:Int, param:Int)
        Self.gl10_JOGL10.glTexParameteri(target, pname, param)
    End Method
    

    Method glTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
        Self.gl10_JOGL10.glTexSubImage2D(target, level, xoffset, yoffset, width, height, format, type_, pixels)
    End Method
    

    Method glTranslatef(x:Float, y:Float, z:Float)
        Self.gl10_JOGL10.glTranslatef(x, y, z)
    End Method
    

    Method glVertexPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Self.gl10_JOGL10.glVertexPointer(size, type_, stride, pointer)
    End Method
    

    Method glViewport(x:Int, y:Int, width:Int, height:Int)
        Self.gl10_JOGL10.glViewport(x, y, width, height)
    End Method
    

    Method glBegin(i:Int)
        Self.gl10_JOGL10.glBegin(i)
    End Method
    

    Method glEnd()
        Self.gl10_JOGL10.glEnd()
    End Method
    

    Method glVertex3f(f:Float, f2:Float, f3:Float)
        Self.gl10_JOGL10.glVertex3f(f, f2, f3)
    End Method
    

    Method glPolygonMode(i:Int, i1:Int)
        Self.gl10_JOGL10.glPolygonMode(i, i1)
    End Method
End Type

Type JOGL10_S
    Global jinst:JOGL10_S

    Function jc:JOGL10_S()
        If jinst = Null Then
            jinst = New JOGL10_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

