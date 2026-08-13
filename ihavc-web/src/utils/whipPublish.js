function waitIceGathering(pc, timeoutMs = 2000) {
  if (pc.iceGatheringState === 'complete') {
    return Promise.resolve()
  }
  return new Promise((resolve) => {
    const finish = () => {
      pc.removeEventListener('icegatheringstatechange', onChange)
      resolve()
    }
    const onChange = () => {
      if (pc.iceGatheringState === 'complete') {
        finish()
      }
    }
    pc.addEventListener('icegatheringstatechange', onChange)
    setTimeout(finish, timeoutMs)
  })
}

export function buildWhipUrl(streamKey) {
  return `/rtc/v1/whip/?app=live&stream=${encodeURIComponent(streamKey)}`
}

export async function startWhipPublish(whipUrl, mediaStream) {
  const pc = new RTCPeerConnection({
    iceServers: [{ urls: 'stun:stun.l.google.com:19302' }]
  })
  mediaStream.getTracks().forEach((track) => {
    pc.addTransceiver(track, { direction: 'sendonly', streams: [mediaStream] })
  })
  const offer = await pc.createOffer()
  await pc.setLocalDescription(offer)
  await waitIceGathering(pc)

  const res = await fetch(whipUrl, {
    method: 'POST',
    headers: { 'Content-Type': 'application/sdp' },
    body: pc.localDescription.sdp
  })
  if (!res.ok) {
    mediaStream.getTracks().forEach((track) => track.stop())
    pc.close()
    throw new Error(`WHIP publish failed: ${res.status}`)
  }
  const answer = await res.text()
  await pc.setRemoteDescription({ type: 'answer', sdp: answer })
  return {
    pc,
    stream: mediaStream,
    location: res.headers.get('Location')
  }
}

export function stopWhipPublish(session) {
  if (!session) {
    return
  }
  session.stream?.getTracks().forEach((track) => track.stop())
  session.pc?.close()
  if (session.location) {
    fetch(session.location, { method: 'DELETE' }).catch(() => {})
  }
}
