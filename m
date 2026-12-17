Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCD8606A323
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 13:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=0pAAsdZ9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 72D925037F
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 13:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797514054;
	bh=/l2jN4ksfR5Y7ylcv2P6ftvLYIpQTA6FAuL6HSuOwho=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=0pAAsdZ9ZrVdZ1e6YR3REJAXdcf4LkCuvjUqxEdKgZ3PBspeSH0yreC505dxNxLJS
	 sKaQQl5PGf0ecxmQHthjuGGi6FO6UWHhk+7cXGW9b5jdYQ6HBN9Uy3E3vz83kwHvN2
	 25FvuNkGaiOpWLzsk8lTY0QSJ8njna0ou68iadpuBYDhWyDImmuokGg1EQXDnrE1xS
	 X0RaoYQFwOsuFSqRwJqxp+kBdcIzux9nC62oIooAWOvVKtjFC3O4wK5730FwZnpImN
	 iO07Ka6Q11BX9lK47tD+ars6CLvWnO8t1AYeUlB+lStk0WKu+8Ip1ctWPIAgkv5RaL
	 VNWeJsiR3Tpmw==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B647C40AAE
	for <op-tee@lists.trustedfirmware.org>; Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AE5061B73;
	Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650AE1F0156B;
	Thu, 17 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514048;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KnLndzqz74kFgKYLSWCuzQyWUNOgqGolottFKZxJnAvmE4/CLuLVVSKuoDzbo8CM5
	 Q7rHDrC2+kLLKWIVovNMPnrGvdB0uFOdYMgViHLTZ/bVzekXCW26VF7+7EbQo6+Yq7
	 9/XaZRsxhyHSl3xsRRH9YaHB+rnkIoUWJ+6Mws8voz8kUc8E8N6sZ86les0YpsQ5LN
	 qgGsfX9MQGeUL1X0AfVxvZhKjYOPyfo+XWED+f3PixQ1Kgiif+2Wn9q+0YWzd7WZ0e
	 mCHvIS6ZYYTbEZsZyt+A4ssYdHS1sQQmx0z8T/4SDseIXOUMTVknzPzlQ+tmYbGPRk
	 wX6f2YwWba/4Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
To: Vincent Donnefort <vdonnefort@google.com>
In-Reply-To: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
 <aw_sAlZK4LKIF2BN@google.com>
Date: Thu, 17 Dec 2026 18:57:14 +0530
Message-Id: <179751403402.126338.14852118337622651501.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2944; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/l2jN4ksfR5Y7ylcv2P6ftvLYIpQTA6FAuL6HSuOwho=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVH5vstHtdyHLD9kfr67Lv2x8oV83sPTbVX41ZpvWDv
 teUeD3FjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIAV1GhuuBwrtf9gQ1/lXP
 NNrJd4Znzss7CwKj2Ra7/ptbcDSrJpXhn8IMlQ8+f7/um5NlwsF7MannSlBpkuDT/dtKywWWn1s
 ezQcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[172.105.4.254:from];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[26];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: B647C40AAE
X-Spamd-Bar: ------
Message-ID-Hash: PFG647ECA5F4NFB2LCXZFZTNL5H3DCR3
X-Message-ID-Hash: PFG647ECA5F4NFB2LCXZFZTNL5H3DCR3
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Sumit Garg <sumit.garg@kernel.org>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PFG647ECA5F4NFB2LCXZFZTNL5H3DCR3/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 09:59 +0000, Vincent Donnefort wrote:
> On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > > This series is a follow-up to the discussion that has started here [1].
> > > 
> > > When memory is lent to the Secure world via FF-A, CPU speculative
> > > accesses from NS to the lent pages can still occur as long as it retains
> > > a cacheable mapping to it.
> > 
> > One thing I forgot to ask during last review, in case of hypervisor
> > support like pKVM how are going to handle unmap from stage-2? As I can
> > see from code pKVM doesn't support FF-A lend calls to unmap pages from
> > stage-2.
> > 
> > I think overall it is important to unmap memory from both stage-1 and
> > stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> > the secure world. Is there plan to support stage-2 unmapping like in
> > case of pKVM?
> 
> Unmapping from the stage-1 is enough to protect against speculative accesses.
>

That's fair, I went through the Arm ARM and agree. For the host's own
speculation, the stage-2 is only reached via a valid stage-1 translation.
So with all stage-1 aliases gone, a stage-2 unmap doesn't add anything
there.

It would be good to capture the reasoning and the ordering requirements
in the zap_direct_map() kernel-doc or the commit message though, since
the speculation part is the actual motivation here:

- A speculative read that hits memory firewalled off from NS after the
  lend can raise an SError, so this is a real host stability issue and
  not just a theoretical one.
- The PTE invalidate + TLBI + DSB and the clean+invalidate to PoC have to
  complete before FFA_MEM_LEND, as valid entries can be cached
  speculatively at any time.

> Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
> the original intent for this series. The hypervisor really isn't the place to do
> the unmapping. The platform should be able to work without the need for a
> hypervisor.
> 

Agree for the speculation part, and the series is what FF-A expects from
a Lender when there's no hypervisor: lent memory must not be mapped in
the Lender's translation regime.

However, with a hypervisor as the Relayer the stage-2 unmap isn't really
optional. FF-A spec [1] makes the hypervisor responsible for the stage-2
of a Non-secure EL1 endpoint, and on FFA_MEM_LEND the Relayer must:

"Unmap the memory region from the translation regime of the Lender, if
managed by the Relayer"

including any DMA capable devices assigned to it. So that's an isolation
requirement for pKVM's FF-A proxy rather than something this series should
handle, but it shouldn't be dropped either.

Also note that at EL2 the EL1&0 regime is out-of-context, so the hypervisor
still has to make sure lent memory isn't left mapped in its own EL2
stage-1.

[1] https://support.arm.com/documentation/den0140/k/?lang=en

-Sumit

