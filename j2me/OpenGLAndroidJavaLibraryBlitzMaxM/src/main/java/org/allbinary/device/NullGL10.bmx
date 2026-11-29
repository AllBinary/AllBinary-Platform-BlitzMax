' Generated Code Do Not Modify
' package org.allbinary.device
' juses GL10 Buffer IntBuffer FloatBuffer StringUtil

Type NullGL10 Extends JObject Implements GL10

    Method jinit_NullGL10:NullGL10()
        Return Self
    End Method
    

    Method glActiveTexture(texture:Int)
        Return
    End Method
    

    Method glAlphaFunc(func:Int, ref:Float)
        Return
    End Method
    

    Method glAlphaFuncx(func:Int, ref:Int)
    End Method
    

    Method glBindTexture(target:Int, texture:Int)
        Return
    End Method
    

    Method glBlendFunc(sfactor:Int, dfactor:Int)
        Return
    End Method
    

    Method glClear(mask:Int)
        Return
    End Method
    

    Method glClearColor(red:Float, green:Float, blue:Float, alpha:Float)
        Return
    End Method
    

    Method glClearColorx(red:Int, green:Int, blue:Int, alpha:Int)
    End Method
    

    Method glClearDepthf(depth:Float)
        Return
    End Method
    

    Method glClearDepthx(depth:Int)
    End Method
    

    Method glClearStencil(s:Int)
        Return
    End Method
    

    Method glClientActiveTexture(texture:Int)
        Return
    End Method
    

    Method glColor4f(red:Float, green:Float, blue:Float, alpha:Float)
        Return
    End Method
    

    Method glColor4x(red:Int, green:Int, blue:Int, alpha:Int)
    End Method
    

    Method glColorMask(red:Int, green:Int, blue:Int, alpha:Int)
        Return
    End Method
    

    Method glColorPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Return
    End Method
    

    Method glCompressedTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, imageSize:Int, data:Buffer)
        Return
    End Method
    

    Method glCompressedTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, imageSize:Int, data:Buffer)
        Return
    End Method
    

    Method glCopyTexImage2D(target:Int, level:Int, internalformat:Int, x:Int, y:Int, width:Int, height:Int, border:Int)
        Return
    End Method
    

    Method glCopyTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, x:Int, y:Int, width:Int, height:Int)
        Return
    End Method
    

    Method glCullFace(mode:Int)
        Return
    End Method
    

    Method glDeleteTextures(n:Int, textures:Int[], offset:Int)
        Return
    End Method
    

    Method glDeleteTextures(n:Int, textures:IntBuffer)
        Return
    End Method
    

    Method glDepthFunc(func:Int)
        Return
    End Method
    

    Method glDepthMask(flag:Int)
        Return
    End Method
    

    Method glDepthRangef(zNear:Float, zFar:Float)
        Return
    End Method
    

    Method glDepthRangex(zNear:Int, zFar:Int)
    End Method
    

    Method glDisable(cap:Int)
        Return
    End Method
    

    Method glDisableClientState(array:Int)
        Return
    End Method
    

    Method glDrawArrays(mode:Int, first:Int, count:Int)
        Return
    End Method
    

    Method glDrawElements(mode:Int, count:Int, type_:Int, indices:Buffer)
        Return
    End Method
    

    Method glEnable(cap:Int)
        Return
    End Method
    

    Method glEnableClientState(array:Int)
        Return
    End Method
    

    Method glFinish()
        Return
    End Method
    

    Method glFlush()
        Return
    End Method
    

    Method glFogf(pname:Int, param:Float)
        Return
    End Method
    

    Method glFogfv(pname:Int, params:Float[], offset:Int)
        Return
    End Method
    

    Method glFogfv(pname:Int, params:FloatBuffer)
        Return
    End Method
    

    Method glFogx(pname:Int, param:Int)
    End Method
    

    Method glFogxv(pname:Int, params:Int[], offset:Int)
    End Method
    

    Method glFogxv(pname:Int, params:IntBuffer)
    End Method
    

    Method glFrontFace(mode:Int)
        Return
    End Method
    

    Method glFrustumf(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
        Return
    End Method
    

    Method glFrustumx(left:Int, right:Int, bottom:Int, top:Int, zNear:Int, zFar:Int)
    End Method
    

    Method glGenTextures(n:Int, textures:Int[], offset:Int)
        Return
    End Method
    

    Method glGenTextures(n:Int, textures:IntBuffer)
        Return
    End Method
    

    Method glGetError:Int()
        Return 0
    End Method
    

    Method glGetIntegerv(pname:Int, params:Int[], offset:Int)
        Return
    End Method
    

    Method glGetIntegerv(pname:Int, params:IntBuffer)
        Return
    End Method
    

    Method glGetString:String(name:Int)
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method glHint(target:Int, mode:Int)
        Return
    End Method
    

    Method glLightModelf(pname:Int, param:Float)
        Return
    End Method
    

    Method glLightModelfv(pname:Int, params:Float[], offset:Int)
        Return
    End Method
    

    Method glLightModelfv(pname:Int, params:FloatBuffer)
        Return
    End Method
    

    Method glLightModelx(pname:Int, param:Int)
    End Method
    

    Method glLightModelxv(pname:Int, params:Int[], offset:Int)
    End Method
    

    Method glLightModelxv(pname:Int, params:IntBuffer)
    End Method
    

    Method glLightf(light:Int, pname:Int, param:Float)
        Return
    End Method
    

    Method glLightfv(light:Int, pname:Int, params:Float[], offset:Int)
        Return
    End Method
    

    Method glLightfv(light:Int, pname:Int, params:FloatBuffer)
        Return
    End Method
    

    Method glLightx(light:Int, pname:Int, param:Int)
    End Method
    

    Method glLightxv(light:Int, pname:Int, params:Int[], offset:Int)
    End Method
    

    Method glLightxv(light:Int, pname:Int, params:IntBuffer)
    End Method
    

    Method glLineWidth(width:Float)
        Return
    End Method
    

    Method glLineWidthx(width:Int)
    End Method
    

    Method glLoadIdentity()
        Return
    End Method
    

    Method glLoadMatrixf(m:Float[], offset:Int)
        Return
    End Method
    

    Method glLoadMatrixf(m:FloatBuffer)
        Return
    End Method
    

    Method glLoadMatrixx(m:Int[], offset:Int)
    End Method
    

    Method glLoadMatrixx(m:IntBuffer)
    End Method
    

    Method glLogicOp(opcode:Int)
        Return
    End Method
    

    Method glMaterialf(face:Int, pname:Int, param:Float)
        Return
    End Method
    

    Method glMaterialfv(face:Int, pname:Int, params:Float[], offset:Int)
        Return
    End Method
    

    Method glMaterialfv(face:Int, pname:Int, params:FloatBuffer)
        Return
    End Method
    

    Method glMaterialx(face:Int, pname:Int, param:Int)
    End Method
    

    Method glMaterialxv(face:Int, pname:Int, params:Int[], offset:Int)
    End Method
    

    Method glMaterialxv(face:Int, pname:Int, params:IntBuffer)
    End Method
    

    Method glMatrixMode(mode:Int)
        Return
    End Method
    

    Method glMultMatrixf(m:Float[], offset:Int)
        Return
    End Method
    

    Method glMultMatrixf(m:FloatBuffer)
        Return
    End Method
    

    Method glMultMatrixx(m:Int[], offset:Int)
    End Method
    

    Method glMultMatrixx(m:IntBuffer)
    End Method
    

    Method glMultiTexCoord4f(target:Int, s:Float, t:Float, r:Float, q:Float)
        Return
    End Method
    

    Method glMultiTexCoord4x(target:Int, s:Int, t:Int, r:Int, q:Int)
    End Method
    

    Method glNormal3f(nx:Float, ny:Float, nz:Float)
        Return
    End Method
    

    Method glNormal3x(nx:Int, ny:Int, nz:Int)
    End Method
    

    Method glNormalPointer(type_:Int, stride:Int, pointer:Buffer)
        Return
    End Method
    

    Method glOrthof(left:Float, right:Float, bottom:Float, top:Float, zNear:Float, zFar:Float)
        Return
    End Method
    

    Method glOrthox(left:Int, right:Int, bottom:Int, top:Int, zNear:Int, zFar:Int)
    End Method
    

    Method glPixelStorei(pname:Int, param:Int)
        Return
    End Method
    

    Method glPointSize(size:Float)
        Return
    End Method
    

    Method glPointSizex(size:Int)
    End Method
    

    Method glPolygonOffset(factor:Float, units:Float)
        Return
    End Method
    

    Method glPolygonOffsetx(factor:Int, units:Int)
    End Method
    

    Method glPopMatrix()
        Return
    End Method
    

    Method glPushMatrix()
        Return
    End Method
    

    Method glReadPixels(x:Int, y:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
        Return
    End Method
    

    Method glRotatef(angle:Float, x:Float, y:Float, z:Float)
        Return
    End Method
    

    Method glRotatex(angle:Int, x:Int, y:Int, z:Int)
        Return
    End Method
    

    Method glSampleCoverage(value:Float, invert:Int)
        Return
    End Method
    

    Method glSampleCoveragex(value:Int, invert:Int)
    End Method
    

    Method glScalef(x:Float, y:Float, z:Float)
        Return
    End Method
    

    Method glScalex(x:Int, y:Int, z:Int)
        Return
    End Method
    

    Method glScissor(x:Int, y:Int, width:Int, height:Int)
        Return
    End Method
    

    Method glShadeModel(mode:Int)
        Return
    End Method
    

    Method glStencilFunc(func:Int, ref:Int, mask:Int)
        Return
    End Method
    

    Method glStencilMask(mask:Int)
        Return
    End Method
    

    Method glStencilOp(fail:Int, zfail:Int, zpass:Int)
        Return
    End Method
    

    Method glTexCoordPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Return
    End Method
    

    Method glTexEnvf(target:Int, pname:Int, param:Float)
        Return
    End Method
    

    Method glTexEnvfv(target:Int, pname:Int, params:Float[], offset:Int)
        Return
    End Method
    

    Method glTexEnvfv(target:Int, pname:Int, params:FloatBuffer)
        Return
    End Method
    

    Method glTexEnvx(target:Int, pname:Int, param:Int)
    End Method
    

    Method glTexEnvxv(target:Int, pname:Int, params:Int[], offset:Int)
    End Method
    

    Method glTexEnvxv(target:Int, pname:Int, params:IntBuffer)
    End Method
    

    Method glTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, format:Int, type_:Int, pixels:Buffer)
        Return
    End Method
    

    Method glTexParameterf(target:Int, pname:Int, param:Float)
        Return
    End Method
    

    Method glTexParameterx(target:Int, pname:Int, param:Int)
    End Method
    

    Method glTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, type_:Int, pixels:Buffer)
        Return
    End Method
    

    Method glTranslatef(x:Float, y:Float, z:Float)
        Return
    End Method
    

    Method glTranslatex(x:Int, y:Int, z:Int)
    End Method
    

    Method glVertexPointer(size:Int, type_:Int, stride:Int, pointer:Buffer)
        Return
    End Method
    

    Method glViewport(x:Int, y:Int, width:Int, height:Int)
        Return
    End Method
End Type

Type NullGL10_S
    Global jinst:NullGL10_S
    Field NULL_GL10:NullGL10

    Function jc:NullGL10_S()
        If jinst = Null Then
            jinst = New NullGL10_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GL10 = New NullGL10.jinit_NullGL10()
    End Method
End Type

