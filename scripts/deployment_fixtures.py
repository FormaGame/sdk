"""Portable engineering examples, no distribution endpoints or executable payloads."""
from server import FP, package, schema as s
from deployment import digest, locked_bytes


def examples():
    def field(key,kind,**kw):
        return dict(dict(key=key,kind=kind,label=key.split('.')[-1].capitalize(),description='Example '+key,
                         group=key.split('.')[0],order=10,visibility='public',required=False,apply='reload'),**kw)

    def definition(name,*fields):
        return dict(schema=1,id='demo.'+name,version=1,fields=list(fields),
                    groups={f['group']:dict(label=f['group'].title(),order=10) for f in fields})

    voting=definition('voting',*[field('voting.'+k,'string',default=v,minLength=1,maxLength=128)
        for k,v in [('question','What should the next activity be?'),('option1','Street racing'),
                    ('option2','Exploration'),('option3','Free roam')]],
        field('voting.audit_tag','string',visibility='server',maxLength=64))
    chat=definition('chat',field('chat.enabled','boolean',default=True),
        field('chat.history','integer',min=1,max=100,default=20,visibleIf=dict(key='chat.enabled',equals=True)),
        field('chat.filter','string',enum=['strict','standard'],required=True,default='strict'),
        field('chat.webhook','secret',visibility='server',apply='restart'))
    clothing=definition('clothing',field('designer.colors','array',items='string',minLength=1,maxLength=8,
                                       default=['blue','green']))
    environment=definition('environment',field('sky.intensity','number',min=0,max=2,default=0.5,apply='restart'))
    vote=dict(id='demo.voting',kind='resource',version='1.0.0',dependencies={},settingsSha256=digest(voting),
              checksum='a5e96560e596d15fadbbd5e93e826aebf49b53285ea22cce947ae442882e5297',
              capabilities='commands config.read log native.observe network.client network.receive permissions.check resources runtime.read server.read session.read state.read state.write subscriptions.remove tasks'.split())
    echo=dict(id='demo.echo',version='1.0.0',kind='resource',dependencies={},
              checksum='60064a60a08af7deb614e1a59c1e5f4c7ee8b822f01d255ef307301db53dd552',
              capabilities=['log','network.client','network.receive'])
    base=dict(schema=1,framework='1.0.0',fingerprint=FP)
    grey=dict(base,id='demo.greybox',name='Greybox',description='Blank local deployment',publisher='demo.local',
              source='local',experience='demo.greybox',version='1.0.0',map='/Game/Maps/Greybox',
              required=[],optional=[],packages=[],defaults={},requirements=dict(freeBytes=1024,capabilities=[]),
              server=dict(maxPlayers=2,tickHz=30,visibility='private'))
    recipe=dict(grey,id='demo.voting',name='Voting',description='Reference deployment',experience='demo.voting',
                required=['demo.voting'],packages=[vote],defaults={'demo.voting':{'voting.option1':'Street racing'}},
                requirements=dict(freeBytes=65536,capabilities=vote['capabilities']))
    multi=dict(recipe,id='demo.multiple',name='Voting and optional Echo',packages=[vote,echo],optional=['demo.echo'])
    remote=dict(recipe,source='community',origin='https://recipes.example.invalid')
    import_doc=dict(recipe,source='import',importSha256=digest('approved import'))
    invalid={
        'missing':dict(recipe,required=['demo.missing']),
        'conflict':dict(multi,optional=[],packages=[dict(vote,dependencies={'demo.echo':'1.0.1'}),echo]),
        'cycle':dict(recipe,packages=[dict(vote,dependencies={'demo.voting':'1.0.0'})]),
        'framework':dict(recipe,framework='incompatible'),
        'source':dict(remote,origin='file:///outside'),
        'integrity':dict(recipe,packages=[dict(vote,checksum='bad')]),
        'configuration':dict(recipe,defaults={'demo.voting':{'voting.option1':False}}),
        'execution':dict(recipe,command='forbidden')}
    inventory=dict(schema=1,generation=0,components=[],profiles={})
    components=[dict(kind=k,buildId='fixture.'+k,sha256=digest(k),manifestSha256=digest(k+'.json'),
                     channel='engineering',platform='Win64',architecture='x86_64',management=1,
                     framework='1.0.0',fingerprint=FP) for k in ('cli','manager','server')]
    lock=locked_bytes(recipe,[],{'demo.voting':voting})
    tx=dict(schema=1,transaction='a'*32)
    plan=dict(tx,profile='voting',action='create',inventorySha256=digest(inventory),recipeSha256=digest(recipe),
              lockSha256=package.digest(lock),profileSha256=digest('staged profile'),components=components,
              selected=[],freeBytes=65536)
    progress=[dict(tx,sequence=i,phase=name) for i,name in enumerate(s.PHASES,1)]
    installed=dict(inventory,generation=1,profiles={'voting':plan['profileSha256']},components=components)
    result=dict(tx,status='installed',code='ok',recoverable=False,rollback='unneeded',inventorySha256=digest(installed))
    rollback=dict(tx,status='failed',code='unhealthy',recoverable=True,rollback='restored',inventorySha256=digest(inventory))
    local=dict(base,sdkSha256=digest('test sdk'),lockSha256=plan['lockSha256'],project='experience.toml',
               buildId='fixture.client',configuration='Shipping',versions=[2,1],developerSupported=True,
               developerMode=True,trustedInstall=True,authorizedLocalLaunch=True,remoteSession=False)
    docs=dict(recipe=recipe,greybox=grey,multiple=multi,remote=remote,existing=import_doc,
              settings=voting,chat=chat,clothing=clothing,environment=environment,
              inventory=inventory,plan=plan,progress=progress[0],result=result,localDevelopment=local,
              transaction=dict(events=progress,installed=installed,rollback=rollback),rejected=invalid)
    outputs={k+'.json':package.encode(v) for k,v in docs.items()}
    outputs['voting.lock']=lock
    key,sig=package.crypto('fixture',outputs['remote.json']).split()
    outputs['remote.sig']=package.encode(dict(schema=1,algorithm='Ed25519',key_id=package.key_id(key),signature=sig))
    return outputs
